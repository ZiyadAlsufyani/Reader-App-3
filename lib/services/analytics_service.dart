import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:amplify_flutter/amplify_flutter.dart';

class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  FirebaseAnalytics? _analytics;
  FirebaseAnalyticsObserver? _observer;

  // Screen time tracking
  final Map<String, DateTime> _screenStartTimes = {};
  final Map<String, int> _screenVisitCounts = {};

  // Book reading tracking
  final Map<String, DateTime> _bookStartTimes = {};
  final Map<String, int> _bookReadCounts = {};

  FirebaseAnalytics? get analytics => _analytics;
  FirebaseAnalyticsObserver? get observer => _observer;

  Future<void> initialize() async {
    try {
      await Firebase.initializeApp();
      _analytics = FirebaseAnalytics.instance;
      _observer = FirebaseAnalyticsObserver(analytics: _analytics!);

      // Enable analytics collection
      await _analytics!.setAnalyticsCollectionEnabled(true);

      safePrint('Firebase Analytics initialized successfully');
    } catch (e) {
      safePrint('Error initializing Firebase Analytics: $e');
    }
  }

  // User Properties
  Future<void> setUserId(String userId) async {
    try {
      await _analytics?.setUserId(id: userId);
      safePrint('Successfully set user ID in Firebase Analytics: $userId');
    } catch (e) {
      safePrint('Error setting user ID: $e');
    }
  }

  Future<void> setUserProperty(String name, String value) async {
    try {
      await _analytics?.setUserProperty(name: name, value: value);
    } catch (e) {
      safePrint('Error setting user property: $e');
    }
  }

  // Set user properties for Firebase Analytics
  Future<void> identifyUser(String userId,
      {String? email, String? name}) async {
    try {
      await setUserId(userId);

      if (email != null) {
        await setUserProperty('email', email);
      }

      if (name != null) {
        await setUserProperty('name', name);
      }

      await setUserProperty('country', 'SA'); // Saudi Arabia

      safePrint('Successfully identified user in Firebase Analytics');
    } catch (e) {
      safePrint('Error identifying user in Firebase Analytics: $e');
    }
  }

  // Daily Login Tracking
  Future<void> trackDailyLogin() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final today = DateTime.now().toIso8601String().split('T')[0];
      final lastLoginDate = prefs.getString('last_login_date');

      if (lastLoginDate != today) {
        await _analytics?.logEvent(
          name: 'daily_login',
          parameters: {
            'date': today,
            'timestamp': DateTime.now().millisecondsSinceEpoch,
          },
        );

        await prefs.setString('last_login_date', today);

        // Increment total login days
        final totalLoginDays = prefs.getInt('total_login_days') ?? 0;
        await prefs.setInt('total_login_days', totalLoginDays + 1);

        await _analytics?.setUserProperty(
          name: 'total_login_days',
          value: (totalLoginDays + 1).toString(),
        );
      }

      // Track login frequency
      await _trackLoginFrequency();
    } catch (e) {
      safePrint('Error tracking daily login: $e');
    }
  }

  Future<void> _trackLoginFrequency() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final today = DateTime.now();
      final loginDates = prefs.getStringList('login_dates') ?? [];

      // Add today's login
      final todayString = today.toIso8601String().split('T')[0];
      if (!loginDates.contains(todayString)) {
        loginDates.add(todayString);

        // Keep only last 30 days
        final thirtyDaysAgo = today.subtract(const Duration(days: 30));
        loginDates.removeWhere((date) {
          final loginDate = DateTime.parse(date);
          return loginDate.isBefore(thirtyDaysAgo);
        });

        await prefs.setStringList('login_dates', loginDates);
      }

      // Calculate login frequency (days logged in last 30 days)
      final loginFrequency = loginDates.length;

      await _analytics?.logEvent(
        name: 'login_frequency',
        parameters: {
          'days_logged_in_last_30': loginFrequency,
          'timestamp': today.millisecondsSinceEpoch,
        },
      );

      await _analytics?.setUserProperty(
        name: 'login_frequency_30d',
        value: loginFrequency.toString(),
      );
    } catch (e) {
      safePrint('Error tracking login frequency: $e');
    }
  }

  // Authentication Method Tracking
  Future<void> trackSignUp(String method) async {
    try {
      await _analytics?.logSignUp(
        signUpMethod: method, // 'google' or 'email_password'
      );

      // Also log custom event for additional tracking
      await _analytics?.logEvent(
        name: 'user_signup_method',
        parameters: {
          'signup_method': method,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
      );
    } catch (e) {
      safePrint('Error tracking sign up: $e');
    }
  }

  Future<void> trackLogin(String method) async {
    try {
      await _analytics?.logLogin(
        loginMethod: method, // 'google' or 'email_password'
      );

      // Also log custom event for additional tracking
      await _analytics?.logEvent(
        name: 'user_login_method',
        parameters: {
          'login_method': method,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
      );

      // Track daily login after successful login
      await trackDailyLogin();
    } catch (e) {
      safePrint('Error tracking login: $e');
    }
  }

  // Screen Time Tracking
  Future<void> startScreenTimer(String screenName) async {
    try {
      _screenStartTimes[screenName] = DateTime.now();
      _screenVisitCounts[screenName] =
          (_screenVisitCounts[screenName] ?? 0) + 1;

      await _analytics?.logEvent(
        name: 'screen_view',
        parameters: {
          'screen_name': screenName,
          'visit_count': _screenVisitCounts[screenName] ?? 1,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
      );
    } catch (e) {
      safePrint('Error starting screen timer: $e');
    }
  }

  Future<void> endScreenTimer(String screenName) async {
    try {
      final startTime = _screenStartTimes[screenName];
      if (startTime != null) {
        final endTime = DateTime.now();
        final duration = endTime.difference(startTime).inSeconds;

        await _analytics?.logEvent(
          name: 'screen_time',
          parameters: {
            'screen_name': screenName,
            'duration_seconds': duration,
            'visit_count': _screenVisitCounts[screenName] ?? 1,
            'timestamp': endTime.millisecondsSinceEpoch,
          },
        );

        // Update total screen time
        await _updateTotalScreenTime(screenName, duration);

        _screenStartTimes.remove(screenName);
      }
    } catch (e) {
      safePrint('Error ending screen timer: $e');
    }
  }

  Future<void> _updateTotalScreenTime(String screenName, int duration) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'total_time_$screenName';
      final totalTime = prefs.getInt(key) ?? 0;
      final newTotalTime = totalTime + duration;

      await prefs.setInt(key, newTotalTime);

      await _analytics?.setUserProperty(
        name: 'total_${screenName}_time',
        value: newTotalTime.toString(),
      );
    } catch (e) {
      safePrint('Error updating total screen time: $e');
    }
  }

  // Book Reading Analytics
  Future<void> startBookReading(String bookId, String bookTitle) async {
    try {
      _bookStartTimes[bookId] = DateTime.now();

      await _analytics?.logEvent(
        name: 'book_start_reading',
        parameters: {
          'book_id': bookId,
          'book_title': bookTitle,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
      );
    } catch (e) {
      safePrint('Error starting book reading: $e');
    }
  }

  Future<void> endBookReading(String bookId, String bookTitle) async {
    try {
      final startTime = _bookStartTimes[bookId];
      if (startTime != null) {
        final endTime = DateTime.now();
        final duration = endTime.difference(startTime).inSeconds;

        // Increment book read count
        _bookReadCounts[bookId] = (_bookReadCounts[bookId] ?? 0) + 1;

        await _analytics?.logEvent(
          name: 'book_reading_session',
          parameters: {
            'book_id': bookId,
            'book_title': bookTitle,
            'duration_seconds': duration,
            'session_count': _bookReadCounts[bookId] ?? 1,
            'timestamp': endTime.millisecondsSinceEpoch,
          },
        );

        // Update book statistics
        await _updateBookStatistics(bookId, bookTitle, duration);

        _bookStartTimes.remove(bookId);
      }
    } catch (e) {
      safePrint('Error ending book reading: $e');
    }
  }

  Future<void> trackBookCompleted(
      String bookId, String bookTitle, int totalReadingTime) async {
    try {
      await _analytics?.logEvent(
        name: 'book_completed',
        parameters: {
          'book_id': bookId,
          'book_title': bookTitle,
          'total_reading_time_seconds': totalReadingTime,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
      );

      // Update user properties
      final prefs = await SharedPreferences.getInstance();
      final totalBooksRead = prefs.getInt('total_books_read') ?? 0;
      await prefs.setInt('total_books_read', totalBooksRead + 1);

      await _analytics?.setUserProperty(
        name: 'total_books_read',
        value: (totalBooksRead + 1).toString(),
      );
    } catch (e) {
      safePrint('Error tracking book completion: $e');
    }
  }

  Future<void> _updateBookStatistics(
      String bookId, String bookTitle, int sessionDuration) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Update total reading time for this book
      final bookTimeKey = 'book_time_$bookId';
      final totalBookTime = prefs.getInt(bookTimeKey) ?? 0;
      final newTotalBookTime = totalBookTime + sessionDuration;
      await prefs.setInt(bookTimeKey, newTotalBookTime);

      // Update read count for this book
      final bookCountKey = 'book_count_$bookId';
      final readCount = prefs.getInt(bookCountKey) ?? 0;
      await prefs.setInt(bookCountKey, readCount + 1);

      // Update overall reading statistics
      final totalReadingTime = prefs.getInt('total_reading_time') ?? 0;
      await prefs.setInt(
          'total_reading_time', totalReadingTime + sessionDuration);

      await _analytics?.setUserProperty(
        name: 'total_reading_time',
        value: (totalReadingTime + sessionDuration).toString(),
      );

      // Log individual book statistics
      await _analytics?.logEvent(
        name: 'book_statistics_update',
        parameters: {
          'book_id': bookId,
          'book_title': bookTitle,
          'total_book_time': newTotalBookTime,
          'book_read_count': readCount + 1,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
      );
      // Update daily reading time
      final today = DateTime.now().toIso8601String().split('T')[0];
      final dailyKey = 'daily_reading_$today';
      final dailyTime = prefs.getInt(dailyKey) ?? 0;
      await prefs.setInt(dailyKey, dailyTime + sessionDuration);
    } catch (e) {
      safePrint('Error updating book statistics: $e');
    }
  }

  // General Events
  Future<void> trackCustomEvent(
      String eventName, Map<String, Object> parameters) async {
    try {
      await _analytics?.logEvent(
        name: eventName,
        parameters: parameters,
      );
    } catch (e) {
      safePrint('Error tracking custom event: $e');
    }
  }

  // Weekly/Monthly Reports
  Future<void> generateWeeklyReport() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final totalReadingTime = prefs.getInt('total_reading_time') ?? 0;
      final totalBooksRead = prefs.getInt('total_books_read') ?? 0;
      final totalLoginDays = prefs.getInt('total_login_days') ?? 0;

      await _analytics?.logEvent(
        name: 'weekly_report',
        parameters: {
          'total_reading_time_seconds': totalReadingTime,
          'total_books_read': totalBooksRead,
          'total_login_days': totalLoginDays,
          'report_date': DateTime.now().toIso8601String().split('T')[0],
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
      );
    } catch (e) {
      safePrint('Error generating weekly report: $e');
    }
  }

  // Get analytics data for UI display
  Future<Map<String, dynamic>> getAnalyticsData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return {
        'totalReadingTime': prefs.getInt('total_reading_time') ?? 0,
        'totalBooksRead': prefs.getInt('total_books_read') ?? 0,
        'totalLoginDays': prefs.getInt('total_login_days') ?? 0,
        'loginDates': prefs.getStringList('login_dates') ?? [],
      };
    } catch (e) {
      safePrint('Error getting analytics data: $e');
      return {};
    }
  }

  Future<int> getTotalReadingTime() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getInt('total_reading_time') ?? 0;
    } catch (e) {
      return 0;
    }
  }

  Future<int> getDailyReadingTime() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final today = DateTime.now().toIso8601String().split('T')[0];
      return prefs.getInt('daily_reading_$today') ?? 0;
    } catch (e) {
      return 0;
    }
  }
}
