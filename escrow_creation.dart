// escrow_creation.dart
// Maqsad: Nayi surakshit deal (Escrow) banane ka interface

import 'package:flutter/material.dart';

class EscrowCreationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text("Nayi Secure Deal"),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ############################################################
            // [DEAL DETAILS]
            // Kaam kya hai aur kiske saath hai
            // ############################################################
            Text("Deal ka Title", style: TextStyle(color: Colors.white70)),
            SizedBox(height: 8),
            TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Jaise: Logo Design ya Mobile Phone",
                hintStyle: TextStyle(color: Colors.white24),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),

            SizedBox(height: 20),

            Text("Receiver ki ID (UID)", style: TextStyle(color: Colors.white70)),
            SizedBox(height: 8),
            TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Jise paisa milna hai...",
                prefixIcon: Icon(Icons.person, color: Color(0xFF38BDF8)),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),

            SizedBox(height: 20),

            // ############################################################
            // [ESCROW AMOUNT & FEE]
            // Kitna paisa hold pe rakhna hai
            // ############################################################
            Text("Deal ki Rashi (Amount)", style: TextStyle(color: Colors.white70)),
            SizedBox(height: 8),
            TextField(
              keyboardType: TextInputType.number,
              style: TextStyle(color: Colors.amberAccent, fontSize: 24, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                prefixText: "₹ ",
                prefixStyle: TextStyle(color: Colors.amberAccent),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            
            SizedBox(height: 10),
            Text("* VibePay 1% suraksha sulk (Fee) lega.", style: TextStyle(color: Colors.grey, fontSize: 12)),

            SizedBox(height: 40),

            // ############################################################
            // [CREATE DEAL BUTTON]
            // Isse paisa wallet se katkar Escrow mein chala jayega
            // ############################################################
            ElevatedButton(
              onPressed: () {
                _showEscrowConfirm(context);
              },
              child: Text("Secure Deal Banayein", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent.shade700,
                minimumSize: Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEscrowConfirm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Color(0xFF1A1A1A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.security, color: Colors.amberAccent, size: 50),
            SizedBox(height: 15),
            Text("Kya aap sure hain?", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Paisa aapke wallet se katkar VibePay Escrow mein hold ho jayega jab tak kaam poora nahi hota.", 
              textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Haan, Deal Karein"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, minimumSize: Size(double.infinity, 50)),
            ),
          ],
        ),
      ),
    );
  }
}
