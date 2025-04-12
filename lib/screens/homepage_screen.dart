import 'package:flutter/material.dart';
import 'package:reader_app/widgets/homepage/NavigationBar.dart';

class HomepageScreen extends StatefulWidget {
  @override
  _HomepageScreenState createState() => _HomepageScreenState();
}

class _HomepageScreenState extends State<HomepageScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
        length: 3, vsync: this); // Adjust length based on the number of tabs
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE0DDCF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('هلا تركي', style: TextStyle(color: Colors.black)),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: Icon(Icons.book), text: 'الكتب'),
            Tab(icon: Icon(Icons.movie), text: 'الأفلام'),
            Tab(icon: Icon(Icons.gamepad), text: 'الألعاب'),
          ],
          indicatorColor: Colors.black,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Center(
              child:
                  Text('الصفحة الأولى')), // Replace with actual widgets/pages
          Center(child: Text('الصفحة الثانية')),
          Center(child: Text('الصفحة الثالثة')),
        ],
      ),
      bottomNavigationBar: NavigationB(),
    );
  }
}
