import json
import boto3
import urllib.parse
import os
import sys
import random
from typing import Iterable, List, Sequence

# Attempt to import lottie, handling potential missing deps if layer not present (for debug)
try:
    from lottie import Point, objects
    from lottie.exporters import exporters
    from lottie.importers import importers
    from lottie.utils.stripper import float_strip
    from lottie.utils.animation import spring_pull
except ImportError as e:
    print(f"Error importing lottie: {e}")
    # Stop execution so we see the actual import error in the logs
    raise e

s3 = boto3.client('s3')

# ===================== CONFIG =====================
SVG_N_FRAMES = 60
SVG_FRAMERATE = 30
# Animation Config
TARGET_DURATION = 90     # Total frames for the entrance sequence (excluding hold)
BATCH_SPACING = 6
IN_BATCH_JITTER = 3
RANDOM_SEED = 1337
ANIMATION_SPAN = 24
FADE_SPAN = 30
TAIL_HOLD = 60
SPRING_OSCILLATIONS = 4
SPRING_FALLOFF = 12
ENTRY_OFFSET = Point(0, 140)
SPEED_MULTIPLIER = 0.9

def to_point(value):
    if hasattr(value, "x") and hasattr(value, "y"):
        return value
    if isinstance(value, Sequence):
        coords = list(value)
        while len(coords) < 2:
            coords.append(0)
        return Point(*coords[:2])
    return Point(float(value), float(value))

def gather_targets(anim: objects.animation.Animation) -> List[objects.Group]:
    collected: List[objects.Group] = []
    def recurse_shapes(shapes: Iterable[objects.base.Base]):
        for shape in shapes:
            if isinstance(shape, objects.Group) and hasattr(shape, "transform"):
                collected.append(shape)
                child_shapes = getattr(shape, "items", None) or getattr(shape, "shapes", None) or []
                recurse_shapes(child_shapes)

    for layer in anim.layers:
        if isinstance(layer, objects.ShapeLayer):
            before = len(collected)
            recurse_shapes(layer.shapes)
            if len(collected) == before and hasattr(layer, "transform"):
                collected.append(layer)
        elif hasattr(layer, "transform"):
            collected.append(layer)
    return collected

def reset_property(prop, base_value):
    prop.clear_animation(base_value)

def add_keyframe(prop, time: int, value):
    prop.add_keyframe(time, value)

def scaled_frames(value: int) -> int:
    if value <= 0: return value
    return max(1, int(round(value * SPEED_MULTIPLIER)))

SCALED_BATCH_SPACING = scaled_frames(BATCH_SPACING)
SCALED_IN_BATCH_JITTER = scaled_frames(IN_BATCH_JITTER)
SCALED_ANIMATION_SPAN = scaled_frames(ANIMATION_SPAN)
SCALED_FADE_SPAN = scaled_frames(FADE_SPAN)
SCALED_TAIL_HOLD = scaled_frames(TAIL_HOLD)

def prepare_opacity(transform, start: int, total_duration: int):
    reset_property(transform.opacity, 0)
    pre_hold = max(0, start - 1) 
    add_keyframe(transform.opacity, pre_hold, 0)
    add_keyframe(transform.opacity, start + SCALED_FADE_SPAN, 100)
    add_keyframe(transform.opacity, total_duration, 100)

def prepare_position(transform, origin: Point, start: int, total_duration: int):
    reset_property(transform.position, origin)
    kickoff = Point(origin.x + ENTRY_OFFSET.x, origin.y + ENTRY_OFFSET.y)
    add_keyframe(transform.position, start, kickoff)
    spring_pull(
        transform.position,
        origin,
        start,
        start + SCALED_ANIMATION_SPAN,
        falloff=SPRING_FALLOFF,
        oscillations=SPRING_OSCILLATIONS,
    )
    add_keyframe(transform.position, total_duration, origin)

def build_schedule(count: int) -> List[int]:
    """Create semi-randomised start times grouped in batches."""
    rng = random.Random(RANDOM_SEED)
    order = list(range(count))
    rng.shuffle(order)

    schedule = [0] * count
    
    # We start animation at frame 0
    base_start_frame = 0 

    available_time = TARGET_DURATION - SCALED_ANIMATION_SPAN
    if available_time < 0:
        available_time = 0
        
    if SCALED_BATCH_SPACING > 0:
        max_batches = int(available_time / SCALED_BATCH_SPACING) + 1
    else:
        max_batches = count

    if max_batches < 1:
        max_batches = 1
        
    batch_size = (count + max_batches - 1) // max_batches
    batch_size = max(1, batch_size)

    print(f"Dynamic Batching: {count} shapes -> {max_batches} batches of size ~{batch_size}")

    for batch_start_idx in range(0, count, batch_size):
        batch = order[batch_start_idx: batch_start_idx + batch_size]
        batch_id = batch_start_idx // batch_size
        base_time = base_start_frame + batch_id * SCALED_BATCH_SPACING
        for item_idx in batch:
            jitter = rng.randint(0, SCALED_IN_BATCH_JITTER)
            schedule[item_idx] = base_time + jitter
    return schedule

def animate_targets(targets: List[objects.Group]):
    if not targets:
        return SCALED_TAIL_HOLD
    start_times = build_schedule(len(targets))
    total_duration = max(start_times) + SCALED_ANIMATION_SPAN + SCALED_TAIL_HOLD
    for index, target in enumerate(targets):
        if not hasattr(target, "transform"): continue
        transform = target.transform
        origin = to_point(transform.position.value if not transform.position.animated else transform.position.get_value(0))
        start_time = start_times[index]
        prepare_opacity(transform, start_time, total_duration)
        prepare_position(transform, origin, start_time, total_duration)
    return total_duration

def handler(event, context):
    print("Received event: " + json.dumps(event, indent=2))

    # Get the object from the event
    # S3 trigger event structure
    for record in event.get('Records', []):
        bucket = record['s3']['bucket']['name']
        key = urllib.parse.unquote_plus(record['s3']['object']['key'], encoding='utf-8')
        
        if not key.endswith('.svg'):
            print(f"Skipping non-svg file: {key}")
            continue

        download_path = f'/tmp/{os.path.basename(key)}'
        upload_key = f"converted/{os.path.basename(key).replace('.svg', '.json')}"
        upload_path = f'/tmp/{os.path.basename(upload_key)}'

        print(f"Downloading {bucket}/{key} to {download_path}")
        s3.download_file(bucket, key, download_path)

        # Conversion
        try:
            importer = importers.get("svg")
            if not importer:
                raise Exception("SVG importer not found")
            
            an = importer.process(download_path, n_frames=SVG_N_FRAMES, framerate=SVG_FRAMERATE)
            targets = gather_targets(an)
            total_duration = animate_targets(targets)
            
            an.in_point = 0
            an.out_point = total_duration
            
            for layer in an.layers:
                if hasattr(layer, "in_point"):
                    layer.in_point = min(getattr(layer, "in_point", 0), 0)
                if hasattr(layer, "out_point"):
                    layer.out_point = max(getattr(layer, "out_point", SCALED_ANIMATION_SPAN), total_duration)
            
            float_strip(an)
            
            exporter = exporters.get("lottie")
            if not exporter:
                raise Exception("Lottie exporter not found")
            
            exporter.process(an, upload_path)
            
            print(f"Uploading {upload_path} to {bucket}/{upload_key}")
            s3.upload_file(upload_path, bucket, upload_key)
            print("Conversion success")
            
        except Exception as e:
            print(f"Conversion failed: {e}")
            raise e
            
    return {
        'statusCode': 200,
        'body': json.dumps('Process completed')
    }