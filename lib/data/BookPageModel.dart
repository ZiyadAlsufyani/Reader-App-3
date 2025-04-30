class BookPageModel {
  final String pageId;
  final String bookId;
  final int pageNumber;
  final String originalText;
  final String? summarizedText;
  final String? generatedTitle;
  final String? titleImageUrl;
  final DateTime createdAt;

  BookPageModel({
    required this.pageId,
    required this.bookId,
    required this.pageNumber,
    required this.originalText,
    this.summarizedText,
    this.generatedTitle,
    this.titleImageUrl,
    required this.createdAt,
  });

  factory BookPageModel.fromJson(Map<String, dynamic> json) {
    return BookPageModel(
      pageId: json['pageId'] as String,
      bookId: json['bookId'] as String,
      pageNumber: json['pageNumber'] as int,
      originalText: json['originalText'] as String,
      summarizedText: json['summarizedText'] as String?,
      generatedTitle: json['generatedTitle'] as String?,
      titleImageUrl: json['titleImageUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pageId': pageId,
      'bookId': bookId,
      'pageNumber': pageNumber,
      'originalText': originalText,
      'summarizedText': summarizedText,
      'generatedTitle': generatedTitle,
      'titleImageUrl': titleImageUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
