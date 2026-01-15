// login_signup.dart
[span_5](start_span)[span_6](start_span)// Maqsad: Phone/Email input aur OTP verification gateway[span_5](end_span)[span_6](end_span)

import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            [span_7](start_span)[span_8](start_span)Text("Welcome to VibePay", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF38BDF8))), //[span_7](end_span)[span_8](end_span)
            SizedBox(height: 10),
            Text("Apna mobile number darj karein shuru karne ke liye.", style: TextStyle(color: Colors.grey)),
            
            SizedBox(height: 40),

            [span_9](start_span)// Phone Number Input Field[span_9](end_span)
            TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Mobile Number",
                prefixIcon: Icon(Icons.phone, color: Color(0xFF38BDF8)),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),

            SizedBox(height: 25),

            [span_10](start_span)[span_11](start_span)// OTP Button jo user ko KYC page par bhejega[span_10](end_span)[span_11](end_span)
            ElevatedButton(
              onPressed: () {
                [span_12](start_span)// Navigating to KYC page[span_12](end_span)
                Navigator.pushNamed(context, '/kyc');
              },
              child: Text("Get OTP", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                [span_13](start_span)backgroundColor: Color(0xFF38BDF8), // Neon Blue[span_13](end_span)
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),

            // [INSERT SOCIAL LOGIN HERE: Google/Apple login ka code yahan add karein]
          ],
        ),
      ),
    );
  }
}
