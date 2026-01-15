// home_feed.dart
// Maqsad: Stories aur updates dikhane ke liye main hub 

import 'package:flutter/material.dart';

class HomeFeed extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212), // Charcoal background 
      appBar: AppBar(
        title: Text("VibePay", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF38BDF8))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(icon: Icon(Icons.notifications_none), onPressed: () {}),
          IconButton(icon: Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- STORIES SECTION --- 
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Text("Recent Stories", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            Container(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundColor: Color(0xFF38BDF8), // Neon Blue border 
                          child: CircleAvatar(
                            radius: 32,
                            backgroundImage: NetworkImage('https://via.placeholder.com/150'),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text("User $index", style: TextStyle(color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  );
                },
              ),
            ),

            Divider(color: Colors.white12),

            // --- TRENDING UPDATES / FEED SECTION --- 
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05), // Glassmorphism effect 
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white12),
                ),
                child: Center(
                  child: Text("Trending Content / Posts Will Load Here", style: TextStyle(color: Colors.grey)),
                ),
              ),
            ),
            
            // [INSERT PROMOTIONAL BANNER HERE: Referral ya Subscription ke liye] 
          ],
        ),
      ),
    );
  }
}
