import 'dart:typed_data';

class CachedRead {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String authorName;
  final Uint8List? thumbnailBytes; // store image data

  CachedRead({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.authorName,
    this.thumbnailBytes,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'thumbnailUrl': thumbnailUrl,
        'authorName': authorName,
        'thumbnailBytes': thumbnailBytes, // stored directly in Hive
      };

  static CachedRead fromJson(Map<String, dynamic> json) {
    return CachedRead(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      authorName: json['authorName'] as String,
      thumbnailBytes: json['thumbnailBytes'] != null
          ? Uint8List.fromList(List<int>.from(json['thumbnailBytes']))
          : null,
    );
  }
}
