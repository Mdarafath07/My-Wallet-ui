import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:my_wallet/ui/screens/transfers_screens.dart';
import 'card_screen.dart';
import 'home_screen.dart';
import 'more_screens.dart';

class Navigationbar extends StatefulWidget {
  const Navigationbar({super.key});

  @override
  State<Navigationbar> createState() => _NavigationbarState();
}

class _NavigationbarState extends State<Navigationbar> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    CardScreen(),
    TransfersScreens(),
    MoreScreens(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _screens[_currentIndex],

      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(0)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.20),
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.25),
                  Colors.white.withOpacity(0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 15,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              backgroundColor: Colors.transparent,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: const Color(0xff9B79F1),
              unselectedItemColor: Colors.grey[400],
              showUnselectedLabels: true,
              elevation: 0,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              items: [
                BottomNavigationBarItem(
                  icon: Transform.scale(
                    scale: _currentIndex == 0 ? 1.3 : 1.0,
                    child: Image.asset(
                      'assets/home.png',
                      width: 22,
                      height: 22,
                      color: _currentIndex == 0
                          ? const Color(0xff9B79F1)
                          : Colors.grey[400],
                    ),
                  ),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Transform.scale(
                    scale: _currentIndex == 1 ? 1.3 : 1.0,
                    child: Image.asset(
                      'assets/card.png',
                      width: 22,
                      height: 22,
                      color: _currentIndex == 1
                          ? const Color(0xff9B79F1)
                          : Colors.grey[400],
                    ),
                  ),
                  label: 'Cards',
                ),
                BottomNavigationBarItem(
                  icon: Transform.scale(
                    scale: _currentIndex == 2 ? 1.3 : 1.0,
                    child: Image.asset(
                      'assets/transfers.png',
                      width: 22,
                      height: 22,
                      color: _currentIndex == 2
                          ? const Color(0xff9B79F1)
                          : Colors.grey[400],
                    ),
                  ),
                  label: 'Transfers',
                ),
                BottomNavigationBarItem(
                  icon: Transform.scale(
                    scale: _currentIndex == 3 ? 1.3 : 1.0,
                    child: Image.asset(
                      'assets/more.png',
                      width: 22,
                      height: 22,
                      color: _currentIndex == 3
                          ? const Color(0xff9B79F1)
                          : Colors.grey[400],
                    ),
                  ),
                  label: 'More',
                ),
              ],
              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 12,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 11,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
