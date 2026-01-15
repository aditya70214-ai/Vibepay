// kyc_upload.dart
[span_17](start_span)[span_18](start_span)// Maqsad: Aadhaar/PAN aur Selfie upload interface[span_17](end_span)[span_18](end_span)

import 'package:flutter/material.dart';

class KYCUploadScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Identity Verification"), backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _[span_19](start_span)[span_20](start_span)buildUploadCard("Upload Aadhaar / PAN Card", Icons.badge), //[span_19](end_span)[span_20](end_span)
            SizedBox(height: 20),
            _[span_21](start_span)[span_22](start_span)buildUploadCard("Take a Selfie for Verification", Icons.camera_alt), //[span_21](end_span)[span_22](end_span)
            
            Spacer(),

            // [INSERT NEW DOCUMENT FIELD HERE: Jaise Address Proof agar chahiye]

            ElevatedButton(
              onPressed: () {
                [span_23](start_span)// KYC ke baad Security PIN set karne ke liye bhej rahe hain[span_23](end_span)
                Navigator.pushNamed(context, '/security_pin');
              },
              child: Text("Submit & Continue"),
              style: ElevatedButton.styleFrom(
                [span_24](start_span)backgroundColor: Colors.greenAccent.shade700, // Trust & Money Color[span_24](end_span)
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  [span_25](start_span)// Upload widget ka reusable structure[span_25](end_span)
  Widget _buildUploadCard(String title, IconData icon) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        [span_26](start_span)[span_27](start_span)color: Colors.white10, // Glassmorphism style[span_26](end_span)[span_27](end_span)
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF38BDF8), size: 30),
          SizedBox(width: 20),
          Text(title, style: TextStyle(color: Colors.white)),
          Spacer(),
          Icon(Icons.cloud_upload, color: Colors.grey),
        ],
      ),
    );
  }
}
