import 'dart:typed_data';
import 'package:reader_app/models/Read.dart';

class CachedRead {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String authorName;
  final String? category; // added
  final Uint8List? thumbnailBytes;

  CachedRead({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.authorName,
    this.category,
    this.thumbnailBytes,
  });

  /// Create CachedRead from Amplify Read model
  factory CachedRead.fromRead(Read r) {
    return CachedRead(
      id: r.id,
      title: r.title,
      description: r.description ?? '',
      thumbnailUrl: r.thumbnailUrl,
      authorName: r.authorName,
      category: r.category?.name, // EX: "HISTORY"
      thumbnailBytes: null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'thumbnailUrl': thumbnailUrl,
        'authorName': authorName,
        'category': category,
        'thumbnailBytes': thumbnailBytes,
      };

  static CachedRead fromJson(Map<String, dynamic> json) {
    return CachedRead(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      authorName: json['authorName'] as String,
      category: json['category'] as String?,
      thumbnailBytes: json['thumbnailBytes'] != null
          ? Uint8List.fromList(List<int>.from(json['thumbnailBytes']))
          : null,
    );
  }
}
