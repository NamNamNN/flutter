import 'package:flutter/material.dart';
import 'item_page.dart';
import 'oder_page.dart';
import 'customer_page.dart';
import 'person.dart';
import 'supplier_page.dart'; // <-- Thêm import mới

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final Color mainBlue = Colors.blueAccent;

  // Các trang chính
  final List<Widget> _pages = [
    const Center(
      child: Text(
        'Trang chính',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    ),
    const ItemPage(),
    const OderPage(),
    const CustomerPage(),
    const SupplierPage(),
    const PersonPage(),
  ];

  final List<String> _titles = [
    'Trang chính',
    'Hàng hóa',
    'Đơn hàng',
    'Khách hàng',
    'Nhà cung cấp',
    'Cá nhân',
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
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: mainBlue),
              child: const Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            _buildDrawerItem(Icons.home, 'Trang chính', 0),
            _buildDrawerItem(Icons.inventory_2_outlined, 'Hàng hóa', 1),
            _buildDrawerItem(Icons.receipt_long_outlined, 'Đơn hàng', 2),
            _buildDrawerItem(Icons.people_alt_outlined, 'Khách hàng', 3),
            _buildDrawerItem(Icons.store, 'Nhà cung cấp', 4),
            _buildDrawerItem(Icons.person, 'Cá nhân', 5),
          ],
        ),
      ),
      body: _pages[_currentIndex],
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      selected: _currentIndex == index,
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
        Navigator.pop(context); // đóng Drawer sau khi chọn
      },
    );
  }
}
