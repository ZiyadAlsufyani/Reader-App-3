import 'package:flutter/material.dart';
// import 'package:reader_app/services/screen_analytics_mixin.dart'; // No longer needed with FirebaseAnalyticsObserver

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  void initState() {
    super.initState();
    // Screen tracking now handled automatically by FirebaseAnalyticsObserver
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Explore Page',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
