import 'package:cineaudio/Pages/User/Screens/Pages/favorite_screen.dart';
import 'package:cineaudio/Pages/User/Screens/Pages/profile_screen.dart';
import 'package:cineaudio/Pages/User/Screens/Pages/home_screen.dart';
import 'package:cineaudio/Pages/User/Screens/Pages/radio_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:responsive_navigation_bar/responsive_navigation_bar.dart';

class MainScreen extends StatefulWidget {
  final String userUid;
  final String userName;
  final String userEmail;

  const MainScreen({super.key,
    required this.userUid,
    required this.userName,
    required this.userEmail,});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentNavIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const RadioScreen(),
    const FavoriteScreen(),
    const ProfileScreen(),
  ];

  void _changeNavTab(int index) {
    setState(() {
      _currentNavIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: Image.asset(
            "assets/images/Cineaudio logo-01 1.png",
            width: 46,
            height: 48,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hi, ${widget.userName}",
              style: GoogleFonts.oxygen(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            Text(
              "Welcome back!",
              style: GoogleFonts.poppins(
                color: const Color(0xFFED2C67),
                fontWeight: FontWeight.w300,
                fontSize: 14,
              ),
            )
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 20, left: 20),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications,
                color: Color(0xFFED2C67),
              ),
            ),
          )
        ],
      ),
      body: _pages[_currentNavIndex], // Switches the whole page
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ResponsiveNavigationBar(
          fontSize: 16,
          inactiveIconColor: const Color(0xFFED2C67),
          borderRadius: 30,
          backgroundOpacity: 1,
          backgroundColor: const Color(0xFF272727),
          selectedIndex: _currentNavIndex,
          onTabChange: _changeNavTab,
          textStyle: GoogleFonts.oxygen(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
          navigationBarButtons: const <NavigationBarButton>[
            NavigationBarButton(
              text: 'Home',
              icon: Ionicons.home,
              backgroundGradient: LinearGradient(
                colors: [Color(0xFFED2C67),Color(0xFFED2C67)],
              ),
            ),
            NavigationBarButton(
              text: 'Radio',
              icon: Ionicons.radio_outline,
              backgroundGradient: LinearGradient(
                colors: [Color(0xFFED2C67), Color(0xFFED2C67)],
              ),
            ),
            NavigationBarButton(
              text: 'Favorite',
              icon: Ionicons.heart_outline,
              backgroundGradient: LinearGradient(
                colors: [Color(0xFFED2C67), Color(0xFFED2C67)],
              ),
            ),
            NavigationBarButton(
              text: 'Profile',
              icon: Ionicons.person_outline,
              backgroundGradient: LinearGradient(
                colors: [Color(0xFFED2C67),Color(0xFFED2C67)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}