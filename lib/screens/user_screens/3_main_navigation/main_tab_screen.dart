import 'package:flutter/material.dart';
import 'package:mascan_travel/screens/user_screens/2_home/HomeScreen.dart';
import 'package:mascan_travel/screens/user_screens/3_main_navigation/models/main_tab_item.dart';
import 'package:mascan_travel/screens/user_screens/3_main_navigation/tabs/booking_tab_screen.dart';
import 'package:mascan_travel/screens/user_screens/3_main_navigation/tabs/favourite_tab_screen.dart';
import 'package:mascan_travel/screens/user_screens/3_main_navigation/tabs/profile_tab_screen.dart';
import 'package:mascan_travel/screens/user_screens/3_main_navigation/widgets/custom_bottom_navigation.dart';

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    FavouriteTabScreen(),
    BookingTabScreen(),
    ProfileTabScreen(),
  ];

  final List<MainTabItem> _tabs = const [
    MainTabItem(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      accentColor: Color(0xFFFF6B4A), // to'q sariq-qizil
    ),
    MainTabItem(
      label: 'Favourite',
      icon: Icons.favorite_border_rounded,
      activeIcon: Icons.favorite_rounded,
      accentColor: Color(0xFFFF3B7F), // pushti
    ),
    MainTabItem(
      label: 'Booking',
      icon: Icons.calendar_month_outlined,
      activeIcon: Icons.calendar_month_rounded,
      accentColor: Color(0xFF3B82F6), // ko'k
    ),
    MainTabItem(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      accentColor: Color(0xFF10B981), // yashil
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: IndexedStack(index: _currentIndex, children: _screens),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: CustomBottomNavigation(
              items: _tabs,
              currentIndex: _currentIndex,
              onChanged: (index) {
                setState(() => _currentIndex = index);
              },
            ),
          ),
        ],
      ),
    );
  }
}
