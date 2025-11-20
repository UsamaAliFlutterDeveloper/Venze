
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venuze/app/utils/constants/app_fonts.dart';

class AppText extends StatelessWidget {
  final String? text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? align;
  final TextOverflow? overflow;
  final int? maxLines;
  final String? fontFamily;
  final TextStyle? style;
  const AppText({
    super.key,
    this.fontSize,
    this.text,
    this.fontWeight,
    this.color,
    this.align,
    this.overflow,
    this.maxLines,
    this.fontFamily,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style:
      style ??
          TextStyle(
            fontSize: (fontSize ?? 16).sp,
            fontWeight: fontWeight ?? FontWeight.w400,
            color: color ?? Colors.black,
            fontFamily: fontFamily ?? AppFonts.poppins,
          ),
    );
  }
}
