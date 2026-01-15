// wallet_dashboard.dart
// Maqsad: Saare payment features (Send, Scan, History, Escrow) ko ek jagah jodhna

import 'package:flutter/material.dart';
// ########## SABHI FILES KA CONNECTION ##########
import 'send_money.dart';         
import 'qr_scanner.dart';         
import 'transaction_history.dart'; 
import 'escrow_creation.dart';    // ####### ABHI ADD KIYA #######

class WalletDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text("Mera Wallet", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.history, color: Colors.white), 
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TransactionHistory()),
              );
            }
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Balance Card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF38BDF8), Color(0xFF0284C7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Kul Balance", style: TextStyle(color: Colors.white70, fontSize: 16)),
                    SizedBox(height: 10),
                    Text("₹ 45,750.00", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),

              SizedBox(height: 30),

              // Quick Actions (Buttons)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionBtn(Icons.add_circle, "Add", () {}),
                  _buildActionBtn(Icons.arrow_upward, "Send", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SendMoneyScreen()),
                    );
                  }),
                  _buildActionBtn(Icons.qr_code_scanner, "Scan", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => QRScannerScreen()),
                    );
                  }),
                  _buildActionBtn(Icons.account_balance, "Withdraw", () {}),
                ],
              ),

              SizedBox(height: 40),

              // ########## ESCROW SECTION (YAHAN BADLAV KIYA HAI) ##########
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Active Escrow Deals", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  // "Nayi Deal" banane ka button
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => EscrowCreationScreen()),
                      );
                    },
                    child: Text("+ Nayi Deal", style: TextStyle(color: Color(0xFF38BDF8))),
                  ),
                ],
              ),
              
              SizedBox(height: 15),

              // Escrow Card jo click karne par 'EscrowCreation' par le jayega
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EscrowCreationScreen()),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: ListTile(
                    leading: Icon(Icons.security, color: Colors.amberAccent),
                    title: Text("Nayi Secure Deal Shuru Karein", style: TextStyle(color: Colors.white)),
                    subtitle: Text("Paisa hold karne ke liye yahan click karein", style: TextStyle(color: Colors.grey, fontSize: 12)),
                    trailing: Icon(Icons.add_circle_outline, color: Color(0xFF38BDF8)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionBtn(IconData icon, String label, VoidCallback onTap) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xFF1A1A1A),
            child: Icon(icon, color: Color(0xFF38BDF8), size: 28),
          ),
        ),
        SizedBox(height: 8),
        Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}
