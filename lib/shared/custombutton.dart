import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/core/constants/app_buttoncolor.dart';

class Custombutton extends StatelessWidget {
  const Custombutton({
    super.key,
    this.width,
    this.height,
    required this.text,
    required this.fontWeight, required this.onPressed,
  });
  final double? width;
  final double? height;
  final String text;
  final FontWeight fontWeight;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.80),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(2, 4),
            ),
          ],
      
          color: AppButtoncolor.button,
          borderRadius: BorderRadius.circular(10),
        ),
        width: width,
        height: height,
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: GoogleFonts.lexendDeca(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
