// edit_profile.dart
import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(title: Text("Edit Profile"), backgroundColor: Colors.transparent),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(radius: 50, backgroundImage: NetworkImage('https://via.placeholder.com/150')),
                  Positioned(bottom: 0, right: 0, child: CircleAvatar(radius: 15, child: Icon(Icons.camera_alt, size: 15))),
                ],
              ),
            ),
            SizedBox(height: 30),
            TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(labelText: "Pura Naam", labelStyle: TextStyle(color: Colors.grey)),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Update Karein"),
              style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF38BDF8), minimumSize: Size(double.infinity, 50)),
            )
          ],
        ),
      ),
    );
  }
}
