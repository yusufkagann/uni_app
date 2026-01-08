// lib/home_screen.dart
import 'package:flutter/material.dart';
import 'screens/home_content.dart'; // Artık buradan çekiyoruz
import 'campus_screen.dart'; // Mevcut dosyan (yerini değiştirmediysek)
import 'profile_screen.dart'; // Mevcut dosyan

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    const HomeContent(), // Ana Sayfa (Slider + Menü)
    const CampusScreen(), // Kampüs Haritası
    const ProfileScreen(), // Profil
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: const Color(0xFF2596be).withOpacity(0.2),
          labelTextStyle: MaterialStateProperty.all(
            const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ),
        child: NavigationBar(
          height: 70,
          backgroundColor: Colors.white,
          elevation: 2,
          selectedIndex: _selectedIndex,
          onDestinationSelected: (value) =>
              setState(() => _selectedIndex = value),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: Color(0xFF262f59)),
              label: 'Ana Sayfa',
            ),
            NavigationDestination(
              icon: Icon(Icons.location_on_outlined),
              selectedIcon: Icon(Icons.location_on, color: Color(0xFF262f59)),
              label: 'Kampüs',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: Color(0xFF262f59)),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}
