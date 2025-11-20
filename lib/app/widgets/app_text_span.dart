
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venuze/app/utils/constants/app_fonts.dart';

class TextSpanWidget extends StatelessWidget {
  final List<InlineSpan> children;
  final TextAlign? textAlign;

  const TextSpanWidget({
    super.key,
    required this.children,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign ?? TextAlign.start,
      text: TextSpan(
        children: children,
      ),
    );
  }
}

class TSpan extends TextSpan {
  TSpan({
    required String text,
    double? fontSize,
    FontWeight? fontWeight,
    String? fontFamily,
    Color? color,
  }) : super(
    text: text,
    style: TextStyle(
      fontSize: (fontSize ?? 16).sp,
      fontWeight: fontWeight ?? FontWeight.w400,
      color: color ?? Colors.black,
      fontFamily: fontFamily ?? AppFonts.poppins,
    ),
  );
}