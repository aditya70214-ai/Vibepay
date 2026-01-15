// security_center.dart
import 'package:flutter/material.dart';

class SecurityCenter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(title: Text("Security Center"), backgroundColor: Colors.transparent),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            _buildSecurityOption(Icons.fingerprint, "Fingerprint Lock", true),
            _buildSecurityOption(Icons.lock_outline, "Change Security PIN", false),
            _buildSecurityOption(Icons.devices, "Manage Logged-in Devices", false),
            _buildSecurityOption(Icons.history, "Login Activity", false),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityOption(IconData icon, String title, bool hasSwitch) {
    return ListTile(
      leading: Icon(icon, color: Color(0xFF38BDF8)),
      title: Text(title, style: TextStyle(color: Colors.white)),
      trailing: hasSwitch 
          ? Switch(value: true, onChanged: (v){}, activeColor: Color(0xFF38BDF8))
          : Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 16),
    );
  }
}
