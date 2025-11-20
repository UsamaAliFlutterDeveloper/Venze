import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venuze/app/utils/constants/app_fonts.dart';

class OrDivider extends StatelessWidget {
  final String text;
  final Color lineColor;
  final Color textColor;

  const OrDivider({
    super.key,
    this.text = "or continue with",
    this.lineColor = const Color(0xFFDDDDDD),
    this.textColor = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 1.h,
          width: 50.w,
          color: lineColor,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: textColor,
              fontWeight: FontWeight.w500,
              fontFamily: AppFonts.poppins,
            ),
          ),
        ),
        Container(
          height: 1.h,
          width: 50.w,
          color: lineColor,
        ),
      ],
    );
  }
}