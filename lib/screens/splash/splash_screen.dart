import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_copybox_ui/screens/copybox/copybox_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const CopyboxScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBg,
      body: SafeArea(
        child: Column(
          children: [

            
            SizedBox(height: 169.h),

            Center(
              child: Image.asset(
                'assets/images/archive.png',
                width: 75.w,
                height: 75.w,
                fit: BoxFit.contain,
              ),
            ),

            
            SizedBox(height: 396.h),

            
            Text(
              'Version 1.0.0',
              style: TextStyle(
                fontSize: 15.sp,
                color: const Color(0xFF0B2230),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
