import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/pages/bottom_page/chat_page.dart';
import 'package:plant_link/pages/bottom_page/home_page.dart';
import 'package:plant_link/pages/bottom_page/order_page.dart';
import 'package:plant_link/pages/bottom_page/profile_page.dart';
import 'package:plant_link/pages/bottom_page/search_page.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  List<Widget> lstBottomScreen = [
    const HomePage(),
    const SearchPage(),
    const OrderPage(),
    const ChatPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Dashboard"),
      //   centerTitle: true,
      // ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: AppColorsWidget.primary.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
        ),
        child: BottomNavigationBar(
          type: .fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2_outlined),
              label: 'Order',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
          backgroundColor: Colors.white,
          selectedItemColor: AppColorsWidget.primary,
          unselectedItemColor: AppColorsWidget.textMuted,
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
