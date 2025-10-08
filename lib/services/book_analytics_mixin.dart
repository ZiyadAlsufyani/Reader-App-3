import '../services/analytics_service.dart';

mixin BookAnalyticsMixin {
  final AnalyticsService _analytics = AnalyticsService();

  // Track when user starts reading a book
  void startBookReading(String bookId, String bookTitle) {
    _analytics.startBookReading(bookId, bookTitle);
  }

  // Track when user stops reading a book
  void endBookReading(String bookId, String bookTitle) {
    _analytics.endBookReading(bookId, bookTitle);
  }

  // Track when user completes a book
  void completeBook(String bookId, String bookTitle, int totalReadingTime) {
    _analytics.trackBookCompleted(bookId, bookTitle, totalReadingTime);
  }

  // Track book interaction events
  void trackBookEvent(String eventName, String bookId, String bookTitle, {Map<String, Object>? additionalParameters}) {
    final parameters = <String, Object>{
      'book_id': bookId,
      'book_title': bookTitle,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    
    if (additionalParameters != null) {
      parameters.addAll(additionalParameters);
    }
    
    _analytics.trackCustomEvent(eventName, parameters);
  }

  // Track book navigation (page turns, bookmarks, etc.)
  void trackBookNavigation(String bookId, String bookTitle, String action, {int? pageNumber, int? progress}) {
    final parameters = <String, Object>{
      'book_id': bookId,
      'book_title': bookTitle,
      'action': action,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    
    if (pageNumber != null) {
      parameters['page_number'] = pageNumber;
    }
    
    if (progress != null) {
      parameters['progress_percentage'] = progress;
    }
    
    _analytics.trackCustomEvent('book_navigation', parameters);
  }

  // Track reading preferences
  void trackReadingPreference(String bookId, String bookTitle, String preferenceType, String preferenceValue) {
    final parameters = <String, Object>{
      'book_id': bookId,
      'book_title': bookTitle,
      'preference_type': preferenceType,
      'preference_value': preferenceValue,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    
    _analytics.trackCustomEvent('reading_preference', parameters);
  }
}