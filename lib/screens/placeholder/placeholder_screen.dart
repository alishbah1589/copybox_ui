import 'package:flutter/material.dart';
import 'package:flutter_copybox_ui/widget/ad_placeholder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFADB6C4),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            
            Padding(
              padding: EdgeInsets.only(
                top: 31.h,
                left: 27.w,
                right: 177.w,
              ),
              child: SizedBox(
                width: 156.w,
                height: 48.h,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0B2230),
                    ),
                  ),
                ),
              ),
            ),

            /// GAP
            SizedBox(height: 49.h),

            /// CONTENT
            Expanded(
              child: Center(
                child: Text(
                  '$title\n(Under Development)',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF0B2230),
                  ),
                ),
              ),
            ),

            /// AD PLACEHOLDER
            const AdPlaceholder(),
          ],
        ),
      ),
    );
  }
}
