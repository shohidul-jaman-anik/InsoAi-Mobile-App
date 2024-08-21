import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'colors_pallete.dart';

extension Scale on BuildContext {
  double get textScale => MediaQuery.of(this).textScaleFactor;
}

class Styles {
  static double _textScale(
    BuildContext context,
  ) {
    //print(MediaQuery.of(context).textScaleFactor);
    return MediaQuery.of(context).textScaleFactor > 1.0
        ? 0.9
        : MediaQuery.of(context).textScaleFactor;
  }

  static TextStyle gothamBold(
    BuildContext context, {
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    double? letterSpacing,
    Shadow? shadow,
    TextDecoration? decoration,
  }) {
    return TextStyle(
        fontSize: (fontSize ?? 14.0.sp) * _textScale(context),
        letterSpacing: letterSpacing ?? 0,
        color: color ?? AppColors.blackColor,
        fontFamily: "Gotham Bold",
        decoration: decoration,
        fontWeight: fontWeight ?? FontWeight.bold,
        shadows: [
          shadow ?? const Shadow(),
        ]);
  }

  static TextStyle gothamRegular(
    BuildContext context, {
    double? fontSize,
    Color? color,
    double height = 1.4,
    FontWeight fontWeight = FontWeight.normal,
    FontStyle fontStyle = FontStyle.normal,
    double? letterSpacing,
    Shadow? shadow,
  }) {
    return TextStyle(
        letterSpacing: letterSpacing ?? 0,
        fontSize: (fontSize ?? 14.0.sp) * _textScale(context),
        color: color ?? AppColors.blackColor,
        fontFamily: "Gotham Regular",
        height: height,
        fontStyle: fontStyle,
        fontWeight: fontWeight,
        shadows: [
          shadow ?? const Shadow(),
        ]);
  }

  static TextStyle gothamMedium(
    BuildContext context, {
    double? fontSize,
    Color? color,
    Shadow? shadow,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    return TextStyle(
        fontSize: (fontSize ?? 14.0.sp) * _textScale(context),
        color: color ?? AppColors.blackColor,
        fontFamily: "Gotham Medium",
        fontWeight: fontWeight,
        shadows: [
          shadow ?? const Shadow(),
        ]);
  }
}
