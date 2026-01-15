// kyc_status_page.dart
import 'package:flutter/material.dart';

class KYCStatusPage extends StatelessWidget {
  final String status = "PENDING"; // APPROVED, REJECTED, PENDING

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(title: Text("KYC Status"), backgroundColor: Colors.transparent),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              status == "PENDING" ? Icons.hourglass_top : Icons.check_circle,
              size: 100,
              color: status == "PENDING" ? Colors.orange : Colors.green,
            ),
            SizedBox(height: 20),
            Text(
              status == "PENDING" ? "Aapki KYC Process mein hai" : "KYC Verified!",
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: EdgeInsets.all(30),
              child: Text(
                "Hum aapke documents check kar rahe hain. Aam taur par isme 24 ghante lagte hain.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
            if (status == "PENDING")
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Theek Hai"),
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF38BDF8)),
              )
          ],
        ),
      ),
    );
  }
}
