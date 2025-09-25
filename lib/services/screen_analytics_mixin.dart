import 'package:flutter/material.dart';
import '../services/analytics_service.dart';

mixin ScreenAnalyticsMixin<T extends StatefulWidget> on State<T> {
  late String screenName;
  final AnalyticsService _analytics = AnalyticsService();

  @override
  void initState() {
    super.initState();
    screenName = T.toString().replaceAll('Screen', '').toLowerCase();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _analytics.startScreenTimer(screenName);
    });
  }

  @override
  void dispose() {
    _analytics.endScreenTimer(screenName);
    super.dispose();
  }

  // Custom method to set screen name if different from class name
  void setScreenName(String name) {
    screenName = name;
  }

  // Method to track custom screen events
  void trackScreenEvent(String eventName, Map<String, Object> parameters) {
    final enrichedParameters = Map<String, Object>.from(parameters);
    enrichedParameters['screen_name'] = screenName;
    enrichedParameters['timestamp'] = DateTime.now().millisecondsSinceEpoch;
    _analytics.trackCustomEvent(eventName, enrichedParameters);
  }
}