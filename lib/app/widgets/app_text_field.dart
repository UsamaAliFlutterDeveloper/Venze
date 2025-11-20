import 'package:flutter/material.dart';
import 'dart:math' as math;

class AppTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final String? initialValue;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String?)? onSaved;
  final Widget? prefix;
  final Widget? suffix;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int? maxLines;
  final double borderRadius;
  final Color borderColor;
  final EdgeInsetsGeometry? contentPadding;
  final double? width;
  final double? height;
  final double fontSize;

  const AppTextFormField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.initialValue,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.prefix,
    this.suffix,
    this.obscureText = false,
    this.keyboardType,
    this.maxLines = 1,
    this.borderRadius = 10.0,
    this.borderColor = Colors.black,
    this.contentPadding,
    this.width,
    this.height,
    this.fontSize = 16.0,
  });

  OutlineInputBorder _buildBorder(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(borderRadius),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    final bool canExpand = height != null && !obscureText;
    final int effectiveMaxLines = obscureText ? 1 : (maxLines ?? 1);

    EdgeInsetsGeometry effectivePadding;
    if (contentPadding != null) {
      effectivePadding = contentPadding!;
    } else if (height != null) {
      final double minVerticalPad = 6.0;
      final double calculated = (height! - fontSize) / 2 - 4.0;
      final double vertical = math.max(minVerticalPad, calculated);
      effectivePadding = EdgeInsets.symmetric(horizontal: 12.0, vertical: vertical);
    } else {
      effectivePadding = const EdgeInsets.symmetric(horizontal: 12.0, vertical: 14.0);
    }

    return SizedBox(
      width: width,
      height: height,
      child: TextFormField(
        controller: controller,
        initialValue: controller == null ? initialValue : null,
        validator: validator,
        onChanged: onChanged,
        onSaved: onSaved,
        obscureText: obscureText,
        keyboardType: keyboardType,
        maxLines: canExpand ? null : effectiveMaxLines,
        expands: canExpand,
        textAlignVertical: height != null ? TextAlignVertical.center : null,
        style: TextStyle(fontSize: fontSize),
        decoration: InputDecoration(
          isDense: height != null ? false : true,
          contentPadding: effectivePadding,
          hintText: hintText,
          labelText: labelText,
          prefixIcon: prefix,
          suffixIcon: suffix,
          prefixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          suffixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          enabledBorder: _buildBorder(borderColor),
          focusedBorder: _buildBorder(borderColor),
          errorBorder: _buildBorder(Colors.red),
          focusedErrorBorder: _buildBorder(Colors.red),
        ),
      ),
    );
  }
}