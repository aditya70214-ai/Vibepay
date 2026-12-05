// send_money.dart
// Maqsad: Kisi doosre user ko paisa bhejne ka interface 

import 'package:flutter/material.dart';

class SendMoneyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text("Paisa Bhejein"),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ############################################################
            // [RECIPIENT SEARCH]
            // Jise paisa bhejna hai, uska naam ya ID dhoondne ke liye
            // ############################################################
            Text("Kise bhejna hai?", style: TextStyle(color: Colors.white, fontSize: 16)),
            SizedBox(height: 10),
            TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Naam, Mobile ya UID likhein...",
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Icon(Icons.search, color: Color(0xFF38BDF8)),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),

            SizedBox(height: 30),

            // ############################################################
            // [AMOUNT INPUT]
            // Kitna paisa bhejna hai wo yahan likhein
            // ############################################################
            Text("Kitna paisa?", style: TextStyle(color: Colors.white, fontSize: 16)),
            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,
              style: TextStyle(color: Color(0xFF38BDF8), fontSize: 32, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                prefixText: "₹ ",
                prefixStyle: TextStyle(fontSize: 32, color: Color(0xFF38BDF8)),
                hintText: "0.00",
                hintStyle: TextStyle(color: Colors.white24),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white24)),
              ),
            ),

            SizedBox(height: 40),

            // Quick Note (Optional)
            TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Koi message? (Optional)",
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
            ),

            Spacer(),

            // ############################################################
            // [CONFIRM BUTTON]
            // Iske baad Security PIN validation screen khulegi
            // ############################################################
            ElevatedButton(
              onPressed: () {
                // Yahan transaction_handler.js (Backend) ko call jayegi
                _showSuccessPopup(context);
              },
              child: Text("Paisa Bhejein", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF38BDF8),
                minimumSize: Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Transaction successful hone par popup dikhane ka function
  void _showSuccessPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, color: Colors.greenAccent, size: 80),
            SizedBox(height: 20),
            Text("Safaltapoorvak Bheja Gaya!", style: TextStyle(color: Colors.white, fontSize: 18)),
            SizedBox(height: 10),
            Text("Aapka len-den poora ho gaya hai.", style: TextStyle(color: Colors.grey), textAlign: TextAlign.center,),
             SizedBox(height: 20),
            TextButton(onPressed: () => Navigator.pop(context), child: Text("Theek Hai", style: TextStyle(color: Color(0xFF38BDF8))))
          ],
        ),
      ),
    );
  }
}
