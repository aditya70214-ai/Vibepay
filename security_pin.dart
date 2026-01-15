// security_pin.dart
[span_5](start_span)// Maqsad: App lock aur transactions ke liye 4-6 digit PIN set-up[span_5](end_span)

import 'package:flutter/material.dart';

class SecurityPinScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              Icon(Icons.lock_person, size: 80, color: Color(0xFF38BDF8)),
              SizedBox(height: 20),
              Text("Set Security PIN", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 10),
              [span_6](start_span)Text("Apne wallet aur transactions ko secure karne ke liye 4 digit ka PIN banayein[span_6](end_span).", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
              
              SizedBox(height: 50),
              
              // PIN Input UI Placeholder
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4, (index) => Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Color(0xFF38BDF8)),
                  ),
                )),
              ),

              Spacer(),

              [span_7](start_span)[span_8](start_span)// Biometric Toggle Option[span_7](end_span)[span_8](end_span)
              ListTile(
                leading: Icon(Icons.fingerprint, color: Color(0xFF38BDF8)),
                title: Text("Enable Biometric Lock", style: TextStyle(color: Colors.white)),
                trailing: Switch(value: true, onChanged: (val) {}),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  [span_9](start_span)// PIN set karne ke baad seedha Dashboard (Navbar) par[span_9](end_span)
                  Navigator.pushReplacementNamed(context, '/dashboard');
                },
                child: Text("Set PIN & Finalize"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF38BDF8),
                  minimumSize: Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
