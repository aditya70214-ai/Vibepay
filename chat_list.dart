// chat_list.dart
// Maqsad: All active chats aur broadcast channels ki list 

import 'package:flutter/material.dart';

class ChatListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text("Messages"),
        backgroundColor: Colors.transparent,
      ),
      body: ListView.separated(
        itemCount: 15,
        separatorBuilder: (context, index) => Divider(color: Colors.white10, indent: 70),
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage('https://via.placeholder.com/150'),
            ),
            title: Text("Rahul Sharma", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            subtitle: Text("Paisa bhej diya hai, check kar lo.", style: TextStyle(color: Colors.grey, fontSize: 13)),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("10:45 AM", style: TextStyle(color: Colors.grey, fontSize: 11)),
                SizedBox(height: 5),
                CircleAvatar(
                  radius: 10,
                  backgroundColor: Color(0xFF38BDF8),
                  child: Text("1", style: TextStyle(fontSize: 10, color: Colors.black, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            onTap: () {
              // Yahan se Chat Window par jayenge (Phase 2 ka agla hissa)
            },
          );
        },
      ),
      // Floating button naya chat shuru karne ke liye
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Color(0xFF38BDF8),
        child: Icon(Icons.message, color: Colors.black),
      ),
    );
  }
}
