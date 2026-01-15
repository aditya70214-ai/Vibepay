// main.dart
// Maqsad: Sari screens ko aapas mein jodhna aur navigation handle karna

import 'package:flutter/material.dart';
import 'splash.dart';
import 'login_signup.dart';
import 'kyc_upload.dart';
import 'security_pin.dart';
import 'navbar.dart';

void main() {
  runApp(VibePayApp());
}

class VibePayApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VibePay',
      
      [span_6](start_span)// Theme: Modern Glassmorphism (Neon Blue & Charcoal)[span_6](end_span)
      theme: ThemeData(
        brightness: Brightness.dark,
        [span_7](start_span)primaryColor: Color(0xFF38BDF8), // Electric Blue[span_7](end_span)
        [span_8](start_span)scaffoldBackgroundColor: Color(0xFF121212), // Charcoal[span_8](end_span)
      ),

      [span_9](start_span)// Routes: Sabhi screens ke raaste[span_9](end_span)
      [span_10](start_span)initialRoute: '/', // Sabse pehle Splash Screen khulegi[span_10](end_span)
      routes: {
        '/': (context) => SplashScreen(), 
        '/login': (context) => LoginScreen(),
        '/kyc': (context) => KYCUploadScreen(),
        '/security_pin': (context) => SecurityPinScreen(),
        '/dashboard': (context) => MainNavigation(),
      },
      
      // [Yahan naye raaste (routes) jodein: Jaise '/chat' ya '/wallet']
    );
  }
}
