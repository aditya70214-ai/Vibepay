// voice_video_call.dart
[span_4](start_span)[span_5](start_span)// Maqsad: Real-time voice aur video calling ka interface[span_4](end_span)[span_5](end_span)

import 'package:flutter/material.dart';

class CallScreen extends StatefulWidget {
  @override
  _CallScreenState createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  bool isVideoOn = true;
  bool isMuted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      [span_6](start_span)[span_7](start_span)// Modern Dark Theme background[span_6](end_span)[span_7](end_span)
      backgroundColor: Color(0xFF0F172A), 
      body: Stack(
        children: [
          // ############################################################
          // [FULL SCREEN VIDEO VIEW]
          // Yahan samne wale ki video dikhegi. Abhi ke liye placeholder hai.
          // ############################################################
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://via.placeholder.com/800x1600'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Top Info (User Name aur Call Time)
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Text("Rahul Sharma", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  Text("02:15", style: TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ),
          ),

          // ############################################################
          // [CALL CONTROL BUTTONS]
          // Call kaatne, mute karne aur video switch karne ke buttons
          // ############################################################
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.only(bottom: 50),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: BoxDecoration(
                [span_8](start_span)color: Colors.black45, // Glassmorphism effect[span_8](end_span)
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Mute Button
                  _buildCallBtn(isMuted ? Icons.mic_off : Icons.mic, isMuted ? Colors.red : Colors.white24, () {
                    setState(() => isMuted = !isMuted);
                  }),
                  
                  SizedBox(width: 20),
                  
                  [span_9](start_span)// End Call Button (Red Accent)[span_9](end_span)
                  _buildCallBtn(Icons.call_end, Colors.redAccent, () {
                    Navigator.pop(context); // Call katne par peeche jayenge
                  }),
                  
                  SizedBox(width: 20),
                  
                  // Video Toggle Button
                  _buildCallBtn(isVideoOn ? Icons.videocam : Icons.videocam_off, isVideoOn ? Colors.white24 : Colors.red, () {
                    setState(() => isVideoOn = !isVideoOn);
                  }),
                ],
              ),
            ),
          ),
          
          // [YAHAN AAP APNI MINI VIDEO FEED ADD KAR SAKTE HAIN]
        ],
      ),
    );
  }

  // Reusable Button UI
  Widget _buildCallBtn(IconData icon, Color bgColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 30,
        backgroundColor: bgColor,
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }
}
