// error_boundary.dart
import 'package:flutter/material.dart';

class ErrorBoundary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.redAccent, size: 80),
            SizedBox(height: 20),
            Text("Kuch Galat Ho Gaya!", style: TextStyle(color: Colors.white, fontSize: 18)),
            TextButton(onPressed: () => Navigator.pop(context), child: Text("Wapas Jayein")),
          ],
        ),
      ),
    );
  }
}
