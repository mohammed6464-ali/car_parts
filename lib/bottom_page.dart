// ignore_for_file: unused_import

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_car_parts/cheack_out.dart';
import 'package:flutter_application_car_parts/detail_page.dart';
import 'package:flutter_application_car_parts/home_page.dart';
import 'package:flutter_application_car_parts/order_page.dart';
import 'package:flutter_application_car_parts/product_detail.dart';
import 'package:flutter_application_car_parts/profile_page.dart';
import 'package:google_fonts/google_fonts.dart';


class MainBottomNav extends StatefulWidget {
  const MainBottomNav({super.key});

  @override
  State<MainBottomNav> createState() => _MainBottomNavState();
}

class _MainBottomNavState extends State<MainBottomNav> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    OrderReviewPage(),
    OrdersPage(),
    UserProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // مهم عشان الجلاسي يظهر بشكل ناعم
      body: _pages[_currentIndex],

      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15), // الجلاسي ✨
          child: BottomNavigationBar(
            backgroundColor: Colors.white.withOpacity(0.7), // شفاف ناعم
            elevation: 0,
            currentIndex: _currentIndex,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home, color: Colors.blue),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                activeIcon: Icon(Icons.shopping_cart, color: Colors.blue),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.list_alt_outlined),
                activeIcon: Icon(Icons.list_alt, color: Colors.blue),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_2),
                activeIcon: Icon(Icons.person_2, color: Colors.blue),
                label: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
