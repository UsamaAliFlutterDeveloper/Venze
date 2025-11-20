import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venuze/app/utils/constants/app_fonts.dart';

class SocialButton extends StatelessWidget {
  final String title;
  final Color bgColor;
  final Color textColor;
  final Widget icon;
  final VoidCallback onTap;
  final double height;
  final double radius;

  const SocialButton({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.bgColor = Colors.white,
    this.textColor = Colors.black,
    this.height = 50,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height.h,
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
          const Spacer(),
            Text(
              title,
              style: TextStyle(
                color: textColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFonts.poppins,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}