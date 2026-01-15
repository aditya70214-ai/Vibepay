// my_profile.dart
// Maqsad: User ki profile, QR code aur settings dikhana

import 'package:flutter/material.dart';

class MyProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 60),
            // ############################################################
            // [USER INFO SECTION]
            // Photo, Naam aur UID
            // ############################################################
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Color(0xFF38BDF8),
                    child: CircleAvatar(
                      radius: 47,
                      backgroundImage: NetworkImage('https://via.placeholder.com/150'),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text("Aapka Naam", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  Text("UID: vibepay@98765", style: TextStyle(color: Color(0xFF38BDF8))),
                ],
              ),
            ),

            SizedBox(height: 30),

            // ############################################################
            // [USER QR CODE]
            // Paise prapt karne ke liye scan karne wala code
            // ############################################################
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.qr_code_scanner, size: 150, color: Colors.black),
            ),
            SizedBox(height: 10),
            Text("Paise mangwane ke liye ise scan karwayein", style: TextStyle(color: Colors.grey, fontSize: 12)),

            SizedBox(height: 30),

            // ############################################################
            // [SETTINGS OPTIONS]
            // Edit Profile, Privacy, aur Logout
            // ############################################################
            _buildSettingsTile(Icons.person_outline, "Edit Profile", () {}),
            _buildSettingsTile(Icons.security, "Privacy & Security", () {}),
            _buildSettingsTile(Icons.help_outline, "Help & Support", () {}),
            _buildSettingsTile(Icons.logout, "Logout", () {}, isLogout: true),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, VoidCallback onTap, {bool isLogout = false}) {
    return ListTile(
      leading: Icon(icon, color: isLogout ? Colors.redAccent : Color(0xFF38BDF8)),
      title: Text(title, style: TextStyle(color: isLogout ? Colors.redAccent : Colors.white)),
      trailing: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white24),
      onTap: onTap,
    );
  }
}
