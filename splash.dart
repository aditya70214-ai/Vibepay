// splash.dart
[span_13](start_span)[span_14](start_span)// Maqsad: Logo aur branding dikhana[span_13](end_span)[span_14](end_span)

import 'package:flutter/material.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    [span_15](start_span)// 2 second ka timer: Uske baad login page[span_15](end_span)
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            [span_16](start_span)// App Logo Placeholder[span_16](end_span)
            Icon(Icons.account_balance_wallet, size: 80, color: Color(0xFF38BDF8)),
            SizedBox(height: 20),
            Text(
              "VibePay",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            [span_17](start_span)// [Yahan aap apna animation ya slogan daal sakte hain][span_17](end_span)
          ],
        ),
      ),
    );
  }
}
