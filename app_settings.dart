// app_settings.dart
import 'package:flutter/material.dart';

class AppSettings extends StatefulWidget {
  @override
  _AppSettingsState createState() => _AppSettingsState();
}

class _AppSettingsState extends State<AppSettings> {
  bool isDarkMode = true;
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(title: Text("Settings"), backgroundColor: Colors.transparent),
      body: ListView(
        children: [
          _buildSettingsTile("Dark Mode", Icons.dark_mode, isDarkMode, (val) => setState(() => isDarkMode = val)),
          _buildSettingsTile("Push Notifications", Icons.notifications, notificationsEnabled, (val) => setState(() => notificationsEnabled = val)),
          ListTile(
            leading: Icon(Icons.lock, color: Color(0xFF38BDF8)),
            title: Text("Change Security PIN", style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.language, color: Color(0xFF38BDF8)),
            title: Text("Change Language (Hindi/English)", style: TextStyle(color: Colors.white)),
            onTap: () {},
          ),
          Divider(color: Colors.white12),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.redAccent),
            title: Text("Logout", style: TextStyle(color: Colors.redAccent)),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(String title, IconData icon, bool val, Function(bool) onChanged) {
    return SwitchListTile(
      secondary: Icon(icon, color: Color(0xFF38BDF8)),
      title: Text(title, style: TextStyle(color: Colors.white)),
      value: val,
      onChanged: onChanged,
      activeColor: Color(0xFF38BDF8),
    );
  }
}
