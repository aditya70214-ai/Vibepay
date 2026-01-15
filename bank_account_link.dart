// bank_account_link.dart
import 'package:flutter/material.dart';

class BankAccountLink extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(title: Text("Bank Account Jodein"), backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildBankInput("Bank ka Naam", Icons.account_balance),
            _buildBankInput("Account Number", Icons.numbers),
            _buildBankInput("IFSC Code", Icons.code),
            _buildBankInput("Account Holder ka Naam", Icons.person),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Backend: bank_transfer_service.js se connect hoga
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Bank Account Link ho gaya!")));
                Navigator.pop(context);
              },
              child: Text("Verify aur Jodein", style: TextStyle(fontWeight: FontWeight.bold)),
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

  Widget _buildBankInput(String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey),
          prefixIcon: Icon(icon, color: Color(0xFF38BDF8)),
          filled: true,
          fillColor: Colors.white10,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
