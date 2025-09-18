import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'more_screen.dart'; // add import
class HomeScreen extends StatefulWidget {
  final Map<String, dynamic>? userData; // you can change type depending on what you pass

  const HomeScreen({Key? key, this.userData}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 1; // Courses tab selected by default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentIndex == 4 ? "More" : "MoodleLMS"),
        actions: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey[400],
            child: Text("AU", style: TextStyle(color: Colors.white)),
          ),
          SizedBox(width: 12),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.palette_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.school_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: ''),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_currentIndex == 1) {
      return _buildCoursesTab();
    } else if (_currentIndex == 4) {
      return MoreScreen(); // Only one "More" heading now
    } else {
      return Center(
        child: Text(
          "Tab ${_currentIndex + 1}",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      );
    }
  }

  Widget _buildCoursesTab() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("My courses",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 40),
          Icon(Icons.menu_book_outlined, size: 80, color: Colors.grey[400]),
          SizedBox(height: 20),
          Text(
            "You are currently not enrolled in any courses.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8),
          Text(
            "Browse all available courses below and start learning.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[700]),
          ),
          SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.search),
            label: Text("Browse all courses"),
          )
        ],
      ),
    );
  }
}
