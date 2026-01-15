// custom_widgets.dart
import 'package:flutter/material.dart';

class VibeButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;

  VibeButton({required this.label, required this.onPressed, this.color = const Color(0xFF38BDF8)});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: Size(double.infinity, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
