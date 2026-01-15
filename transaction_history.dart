// transaction_history.dart
// Maqsad: Pichli sabhi transactions aur unka status dikhana

import 'package:flutter/material.dart';

class TransactionHistory extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text("Transaction History"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: 10, // Abhi ke liye 10 dummy transactions
        padding: EdgeInsets.all(15),
        itemBuilder: (context, index) {
          // ############################################################
          // [TRANSACTION LIST ITEM]
          // Yahan hum dikhayenge ki paisa gaya (Red) ya aaya (Green)
          // ############################################################
          bool isSent = index % 2 == 0; // Sirf design dikhane ke liye logic

          return Container(
            margin: EdgeInsets.only(bottom: 15),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                // Icon based on transaction type
                CircleAvatar(
                  backgroundColor: isSent ? Colors.red.withOpacity(0.1) : Colors.green.withOpacity(0.1),
                  child: Icon(
                    isSent ? Icons.arrow_upward : Icons.arrow_downward,
                    color: isSent ? Colors.redAccent : Colors.greenAccent,
                  ),
                ),
                SizedBox(width: 15),
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isSent ? "Bheja Gaya: Rahul ko" : "Prapt Hua: Amit se",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      Text("15 Jan 2026 • 04:30 PM", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                // Amount
                Text(
                  "${isSent ? "-" : "+"} ₹500",
                  style: TextStyle(
                    color: isSent ? Colors.redAccent : Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
