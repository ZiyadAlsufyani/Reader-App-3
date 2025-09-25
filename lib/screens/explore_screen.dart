import 'package:flutter/material.dart';
import 'package:reader_app/services/screen_analytics_mixin.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> with ScreenAnalyticsMixin {
  @override
  void initState() {
    super.initState();
    setScreenName('explore');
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
