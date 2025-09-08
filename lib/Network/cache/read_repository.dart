// cache/read_repository.dart
import 'package:hive/hive.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'cached_read.dart';

class ReadRepository {
  final Box _box = Hive.box('readsBox');

  // when limit is null, fetch all, otherwise only fetch (limit) reads
  Future<List<CachedRead>> getReads(int? limit) async {
    final cachedReads = _box.values
        .map((e) => CachedRead.fromJson(Map<String, dynamic>.from(e)))
        .toList();

    // Return cached immediately (fast)
    if (cachedReads.isNotEmpty) {
      _refreshFromAWS(cachedReads, limit); // async background refresh
      return cachedReads;
    }

    // No cache → fetch fresh
    return await _refreshFromAWS([], limit);
  }

  Future<List<CachedRead>> _refreshFromAWS(
      List<CachedRead> cachedReads, int? limit) async {
    // returns List<Read> from AWS with limit if provided
    final remoteReads = await ApiService.listReads(limit: limit);

    for (var r in remoteReads) {
      final cached = CachedRead(
        id: r!.id,
        title: r.title,
        description: r.description ?? '',
        thumbnailUrl: r.thumbnailUrl,
        authorName: r.AuthorName,
      );

      // only add/update if not present or changed
      if (!_box.containsKey(r.id) ||
          cached !=
              CachedRead.fromJson(Map<String, dynamic>.from(_box.get(r.id)))) {
        _box.put(r.id, cached.toJson());
      }
    }

    // return the latest list
    return _box.values
        .map((e) => CachedRead.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
