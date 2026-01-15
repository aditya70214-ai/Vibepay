// chat_window.dart
[span_5](start_span)[span_6](start_span)// Maqsad: Individual chat interface jahan text, media aur calling icons honge[span_5](end_span)[span_6](end_span)

import 'package:flutter/material.dart';

class ChatWindow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      [span_7](start_span)backgroundColor: Color(0xFF121212), // Charcoal background[span_7](end_span)
      
      [span_8](start_span)[span_9](start_span)// --- APP BAR (Top Section with Calling Icons) ---[span_8](end_span)[span_9](end_span)
      appBar: AppBar(
        backgroundColor: Color(0xFF1A1A1A),
        title: Row(
          children: [
            CircleAvatar(radius: 18, backgroundImage: NetworkImage('https://via.placeholder.com/150')),
            SizedBox(width: 10),
            Text("Rahul Sharma", style: TextStyle(fontSize: 16)),
          ],
        ),
        actions: [
          // ############################################################
          // [CALLING ICONS SECTION]
          // Voice aur Video call shuru karne ke liye buttons
          // ############################################################
          IconButton(
            icon: Icon(Icons.videocam, color: Color(0xFF38BDF8)), 
            onPressed: () {
               // Agli file voice_video_call.dart yahan link hogi
            }
          ),
          IconButton(
            icon: Icon(Icons.call, color: Color(0xFF38BDF8)), 
            onPressed: () {}
          ),
        ],
      ),

      body: Column(
        children: [
          [span_10](start_span)[span_11](start_span)// --- MESSAGES LIST ---[span_10](end_span)[span_11](end_span)
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(15),
              children: [
                _buildMessageBubble("Namaste! Kya haal hai?", false),
                _buildMessageBubble("Main theek hoon, aap kaise ho?", true),
                _buildMessageBubble("Paisa mil gaya, shukriya!", false),
                
                // [YAHAN NAYE MESSAGES DYNAMICALLY ADD HONGEY]
              ],
            ),
          ),

          [span_12](start_span)// --- MESSAGE INPUT AREA (Bottom Bar) ---[span_12](end_span)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            color: Color(0xFF1A1A1A),
            child: Row(
              children: [
                [span_13](start_span)// Media Attachment (+) Button[span_13](end_span)
                IconButton(
                  icon: Icon(Icons.add_circle_outline, color: Color(0xFF38BDF8)), 
                  onPressed: () {
                    // [YAHAN MEDIA PICKER YA ESCROW OPTION ADD KAREIN]
                  }
                ),
                
                [span_14](start_span)// Text Input Box[span_14](end_span)
                Expanded(
                  child: TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Sandesh likhein...",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                
                [span_15](start_span)// Send Button[span_15](end_span)
                IconButton(
                  icon: Icon(Icons.send, color: Color(0xFF38BDF8)), 
                  onPressed: () {}
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ############################################################
  // [MESSAGE BUBBLE DESIGN]
  // Isse pata chalega ki message bheja gaya hai ya aaya hai
  // ############################################################
  Widget _buildMessageBubble(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe ? Color(0xFF38BDF8) : Colors.white12, // User ke liye Blue, doosre ke liye Grey
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
            bottomLeft: isMe ? Radius.circular(15) : Radius.circular(0),
            bottomRight: isMe ? Radius.circular(0) : Radius.circular(15),
          ),
        ),
        child: Text(
          text, 
          style: TextStyle(color: isMe ? Colors.black : Colors.white)
        ),
      ),
    );
  }
}
