// help_center.dart
import 'package:flutter/material.dart';

class HelpCenter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(title: Text("Help & Support"), backgroundColor: Colors.transparent),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          _buildHelpTile("Paisa kaise bhejein?", "Home page par 'Send' button dabayein..."),
          _buildHelpTile("Escrow kya hai?", "Yeh ek surakshit tarika hai payment hold karne ka..."),
          _buildHelpTile("KYC kitne din mein hogi?", "Aam taur par 24 ghante lagte hain..."),
          SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.chat),
            label: Text("Customer Care se baat karein"),
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF38BDF8), minimumSize: Size(double.infinity, 50)),
          )
        ],
      ),
    );
  }

  Widget _buildHelpTile(String title, String sub) {
    return ExpansionTile(
      title: Text(title, style: TextStyle(color: Colors.white)),
      children: [Padding(padding: EdgeInsets.all(15), child: Text(sub, style: TextStyle(color: Colors.grey)))],
    );
  }
}
