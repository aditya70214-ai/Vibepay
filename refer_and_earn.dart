// refer_and_earn.dart
import 'package:flutter/material.dart';

class ReferAndEarn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      body: Column(
        children: [
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF38BDF8), Color(0xFF1E293B)]),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
            child: Icon(Icons.card_giftcard, size: 100, color: Colors.white),
          ),
          Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              children: [
                Text("Doston ko bulayein, ₹100 kamaein!", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text("Jab aapka dost pehli transaction karega, aap dono ko cashback milega.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                SizedBox(height: 40),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  decoration: BoxDecoration(color: Colors.white10, border: Border.all(color: Color(0xFF38BDF8)), borderRadius: BorderRadius.circular(10)),
                  child: Text("VIBEPAY500", style: TextStyle(color: Colors.white, fontSize: 24, letterSpacing: 5, fontWeight: FontWeight.bold)),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {},
                  child: Text("SHARE NOW"),
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF38BDF8), minimumSize: Size(double.infinity, 55)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
