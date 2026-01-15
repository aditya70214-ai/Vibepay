// navbar.dart
// Maqsad: App ki saari main screens ko aapas mein jodhna (Final Connection)

import 'package:flutter/material.dart';
// ########## STEP 1: SAARI FILES KO IMPORT KIYA HAI ##########
import 'home_feed.dart';        // Screen 1
import 'chat_list.dart';       // Screen 2
import 'wallet_dashboard.dart'; // Screen 3
import 'my_profile.dart';      // Screen 4 (Abhi jo banayi)

class MainNavigation extends StatefulWidget {
  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // ########## STEP 2: SAARI SCREENS KI LIST ##########
  final List<Widget> _pages = [
    HomeFeed(),         // Index 0: Home Tab
    ChatListScreen(),   // Index 1: Chat Tab
    WalletDashboard(),  // Index 2: Wallet Tab
    MyProfileScreen(),  // Index 3: Profile Tab (AB CONNECT HO GAYA HAI)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex], // Button dabane par wahi screen dikhegi

      // ########## STEP 3: NICHE WALE BUTTONS KA DESIGN ##########
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Screen badalne ke liye logic
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xFF1A1A1A), 
        selectedItemColor: Color(0xFF38BDF8), // Neon Blue color
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled), 
            label: "Home"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_rounded), 
            label: "Chat"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_rounded), 
            label: "Wallet"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded), 
            label: "Profile"
          ),
        ],
      ),
    );
  }
}
