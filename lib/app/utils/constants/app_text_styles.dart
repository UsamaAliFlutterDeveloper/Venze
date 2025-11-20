
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_fonts.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = AppFonts.poppins;

  static TextStyle regular(double size, {Color? color}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size.sp,
        fontWeight: FontWeight.w400,
        color: color,
      );

  static TextStyle medium(double size, {Color? color}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size.sp,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle semiBold(double size, {Color? color}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size.sp,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle bold(double size, {Color? color}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size.sp,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle extraBold(double size, {Color? color}) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size.sp,
        fontWeight: FontWeight.w800,
        color: color,
      );
}