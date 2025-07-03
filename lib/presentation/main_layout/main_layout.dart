import 'package:flutter/material.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/browse_tab.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/home_tab.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/profile_tab.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/search_tab.dart';
import 'package:movie_app/presentation/main_layout/tabs/widgets/custom_bottomnavbar.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  List<Widget> tabs = [HomeTab(), SearchTab(), BrowseTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: tabs[_currentIndex]),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomBottomNavbar(
              currentIndex: _currentIndex,
              onTap: _onItemTapped,
            ),
          ),
        ],
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }
}
