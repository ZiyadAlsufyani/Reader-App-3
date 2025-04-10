import 'package:flutter/material.dart';

class TabViews extends StatelessWidget {
  final TabController controller;

  TabViews({required this.controller});

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: controller,
      children: <Widget>[
        Container(color: Colors.red, child: Center(child: Text("Home Screen"))),
        Container(
            color: Colors.green, child: Center(child: Text("Settings Screen"))),
        Container(
            color: Colors.blue, child: Center(child: Text("Profile Screen"))),
      ],
    );
  }
}
