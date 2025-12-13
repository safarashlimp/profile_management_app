import 'package:flutter/material.dart';
import 'package:profile_management_app/core/constants/app_colors/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
   return SafeArea(
      child: Scaffold(
       
        body: const Center(
          child: Text(
            """Manage smart, learn better.
Track every step of your academic journey with ease.
Stay organized, stay ahead, and achieve your goals.
Empowering students and educators to succeed together""",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}