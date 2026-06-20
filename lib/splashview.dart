import 'package:flutter/material.dart';
import 'package:todo_app/core/constants/app_colors.dart';

class Splashview extends StatelessWidget {
  const Splashview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(child: Image.asset("assets/splash.png")),

    );
  }
}