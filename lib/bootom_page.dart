import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_food_delivry/discover.dart';
import 'package:flutter_application_food_delivry/fav.dart';
import 'package:flutter_application_food_delivry/profile.dart';
import 'package:flutter_application_food_delivry/rest.dart';
import 'package:flutter_application_food_delivry/search.dart';

// استدعي الصفحات بتاعتك هنا


class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    DiscoverPage(),
    RestaurantsPage(),
    SearchPage(),
    FavPage(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // يخلي البوتوم بار يطفو فوق الخلفية
      body: _pages[_selectedIndex],

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24), // يخليها راوند
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // البلور الجلاسي
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white.withOpacity(0.3), // شفاف
              elevation: 0,
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              selectedItemColor: Colors.orange, // اللون البرتقالي المختار
              unselectedItemColor: Colors.black,
              showUnselectedLabels: true,
              iconSize: 22, // 🔹 أيقونات صغيرة
              selectedFontSize: 12,
              unselectedFontSize: 11,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.explore),
                  label: 'Discover',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.store),
                  label: 'Restaurants',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search),
                  label: 'Search',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite),
                  label: 'Favorite',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
