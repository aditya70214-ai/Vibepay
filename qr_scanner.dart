// qr_scanner.dart
// Maqsad: QR Code scan karke turant payment shuru karna 

import 'package:flutter/material.dart';

class QRScannerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Camera view ke liye dark background
      appBar: AppBar(
        title: Text("Scan & Pay"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // ############################################################
          // [CAMERA VIEW PLACEHOLDER]
          // Yahan asli camera ka view dikhega. Abhi humne placeholder dala hai.
          // ############################################################
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Scanning Frame
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xFF38BDF8), width: 4),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Icon(Icons.qr_code_2, size: 150, color: Colors.white24),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  "VibePay QR Code ko frame mein rakhein",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),

          // Niche ke Controls (Flashlight aur Gallery)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.only(bottom: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildToolBtn(Icons.flash_on, "Flash"),
                  _buildToolBtn(Icons.photo_library, "Gallery"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolBtn(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.white10,
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 8),
        Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}
