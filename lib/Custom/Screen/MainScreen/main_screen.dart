import 'package:bottom_nav_bar/Custom/Screen/CustomScreen/profile_page.dart';
import 'package:bottom_nav_bar/Custom/custom_bottom_nav.dart';
import 'package:flutter/material.dart';

import '../CustomScreen/home_page.dart' show HomePage;
import '../CustomScreen/search_page.dart' show SearchPage;
import '../CustomScreen/setting_page.dart' show SettingPage;

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Current index
  int currentIndex = 0;

  // 4 pages list
  final List<Widget> pages = [
    const HomePage(),
    const SearchPage(),
    const SettingPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Dynamic body
      body: pages[currentIndex],

      // Custom Bottom Nav
      bottomNavigationBar: CustomBottomNav(
        // Pass index and callback
        selectedIndex: currentIndex,
        onTabChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}