// notifications_page.dart
import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(title: Text("Notifications"), backgroundColor: Colors.transparent),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0xFF38BDF8).withOpacity(0.1),
              child: Icon(Icons.notifications, color: Color(0xFF38BDF8)),
            ),
            title: Text("Paisa Prapt Hua!", style: TextStyle(color: Colors.white)),
            subtitle: Text("Aapko ₹500 prapt huye hain.", style: TextStyle(color: Colors.grey)),
            trailing: Text("Abhi", style: TextStyle(color: Colors.white24, fontSize: 12)),
          );
        },
      ),
    );
  }
}
