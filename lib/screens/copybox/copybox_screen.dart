import 'package:flutter/material.dart';
import 'package:flutter_copybox_ui/screens/settings/settings_screen.dart';

import 'package:flutter_copybox_ui/widget/filter_dialog.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CopyboxScreen extends StatefulWidget {
  const CopyboxScreen({super.key});

  @override
  State<CopyboxScreen> createState() => _CopyboxScreenState();
}

class _CopyboxScreenState extends State<CopyboxScreen> {
  String selected = "all";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFBFC8D4),
      body: SafeArea(
        child: Column(
          children: [

            
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 12.h,
                ),
                children: [
                  _appBar(),
                  SizedBox(height: 10.h),
                  _searchBar(),
                  SizedBox(height: 8.h),
                  _topButtons(),
                  SizedBox(height: 12.h),
                  Align(
                    alignment: Alignment.center,
                    child: _dateWidget(),
                  ),
                  SizedBox(height: 12.h),
                  _noteCard(
                    title: "unnamed",
                    content:
                        "https://open.spotify.com/track/5pBRSczAiFZEtrIwHILqAo",
                    tag: "facebook",
                    time: "10:30 pm",
                  ),
                  SizedBox(height: 10.h),
                  _noteCard(
                    title: "company note",
                    content:
                        "We're pleased to confirm that your portfolio rebalancing was successfully completed.",
                    tag: "add category",
                    time: "08:30 pm",
                  ),
                  SizedBox(height: 10.h),
                  _noteCard(
                    title: "unnamed",
                    content:
                        "https://www.instagram.com/reel/DSIkOFhj7y/",
                    tag: "instagram",
                    time: "08:30 pm",
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),

            
            Container(
              width: 320.w,
              height: 50.h,
              margin: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: const Color(0xFF9CA3AF),
                  width: 1.w,
                ),
              ),
              child: Center(
                child: Text(
                  'Placeholder',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// App Bar
  Widget _appBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "CopyBox",
          style: TextStyle(
            fontSize: 30.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF0B2230),
          ),
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.radio_button_checked,
                size: 30.sp,
                color: Colors.green,
              ),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SettingsScreen(),
                  ),
                );
              },
              icon: Icon(
                Icons.settings,
                size: 30.sp,
                color: const Color(0xFF072137),
              ),
            ),
          ],
        ),
      ],
    );
  }

  
  Widget _searchBar() {
    return Container(
      height: 40.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Icon(Icons.search, size: 18.sp),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "search",
                hintStyle: TextStyle(fontSize: 16.sp),
                border: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.filter_alt_rounded, size: 23.sp),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const FilterDialog(),
              );
            },
          ),
        ],
      ),
    );
  }

  
  Widget _topButtons() {
    final filters = ["all", "facebook", "instagram", "secret keys", "+"];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map(_filterButton).toList(),
      ),
    );
  }

  Widget _filterButton(String text) {
    final isSelected = selected == text;

    return Padding(
      padding: EdgeInsets.only(right: 6.w),
      child: InkWell(
        borderRadius: BorderRadius.circular(20.r),
        onTap: () {
          setState(() {
            selected = text;
          });
        },
        child: Ink(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 8.h,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF2E4A5A)
                : Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: isSelected
                  ? Colors.white
                  : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  
  Widget _dateWidget() {
    final now = DateTime.now();
    final formattedDate =
        "${now.day.toString().padLeft(2, '0')} "
        "${_monthName(now.month)}, ${now.year}, ${_weekDayName(now.weekday)}";

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 6.h,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF2E4A5A),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        formattedDate,
        style: TextStyle(
          color: Colors.white,
          fontSize: 13.sp,
        ),
      ),
    );
  }

  String _monthName(int month) =>
      ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"][month - 1];

  String _weekDayName(int day) =>
      ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"][day - 1];

  
  Widget _noteCard({
    required String title,
    required String content,
    required String tag,
    required String time,
  }) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFF5E7787),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(color: Colors.white70, fontSize: 14.sp)),
          SizedBox(height: 10.h),
          Text(content,
              style: TextStyle(color: Colors.white, fontSize: 15.sp)),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(tag,
                  style: TextStyle(color: Colors.white, fontSize: 12.sp)),
              Text(time,
                  style: TextStyle(color: Colors.white70, fontSize: 12.sp)),
            ],
          ),
        ],
      ),
    );
  }
}
