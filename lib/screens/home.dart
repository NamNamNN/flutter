import 'package:flutter/material.dart';
import 'book.dart';
import 'borrow.dart';
import 'person.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  final Color mainBlue = Colors.blueAccent;
  final Color lightBlue = Colors.lightBlueAccent;

  final List<Widget> _pages = [
    const Center(child: Text('Trang chính', style: TextStyle(fontSize: 22))),
    const Center(child: Text('Book Page - Chưa có nội dung', style: TextStyle(fontSize: 22))),
    const Center(child: Text('Borrow Page - Chưa có nội dung', style: TextStyle(fontSize: 22))),
    const PersonPage(),
  ];

  final List<String> _titles = [
    'Trang chính',
    'Book',
    'Borrow',
    'Person',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        centerTitle: true,
        backgroundColor: mainBlue,
        elevation: 4,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: mainBlue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'Book',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: 'Borrow',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Person',
          ),
        ],
      ),
    );
  }
}
