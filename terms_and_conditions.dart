// terms_and_conditions.dart
import 'package:flutter/material.dart';

class TermsAndConditions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(title: Text("Terms & Conditions"), backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Text(
          "1. Use of Service: VibePay is a financial platform...\n\n"
          "2. Escrow Policy: All secure deals are held by VibePay until verification...\n\n"
          "3. User Responsibility: Users are responsible for their security PINs...\n\n"
          "4. Refunds: Payments once released cannot be reversed except via dispute resolution...",
          style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
        ),
      ),
    );
  }
}
