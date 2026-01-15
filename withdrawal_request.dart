// withdrawal_request.dart
import 'package:flutter/material.dart';

class WithdrawalRequest extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(title: Text("Paisa Nikalein (Withdraw)"), backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Available Balance:", style: TextStyle(color: Colors.grey)),
                  Text("₹ 45,750", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            SizedBox(height: 30),
            TextField(
              keyboardType: TextInputType.number,
              style: TextStyle(color: Colors.white, fontSize: 30),
              decoration: InputDecoration(
                hintText: "Rashi Likhein ₹",
                hintStyle: TextStyle(color: Colors.white24),
                border: UnderlineInputBorder(),
              ),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Backend: payout_service.js call hoga
              },
              child: Text("Bank mein Bhejein"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, minimumSize: Size(double.infinity, 60)),
            ),
          ],
        ),
      ),
    );
  }
}
