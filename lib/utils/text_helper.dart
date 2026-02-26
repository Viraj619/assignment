import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

TextStyle _baseTextStyle({
  required double fontSize,
  FontWeight fontWeight = FontWeight.w400,
  Color color = Colors.black,
}) {
  return TextStyle(
    fontSize: fontSize.sp,
    fontWeight: fontWeight,
    color: color,
  );
}

TextStyle mText24({
  FontWeight mFontWeight = FontWeight.bold,
  Color mColors = Colors.black,
}) =>
    _baseTextStyle(
      fontSize:24,
      fontWeight: mFontWeight,
      color: mColors,
    );

TextStyle mText14({
  FontWeight mFontWeight = FontWeight.w400,
  Color mColors = Colors.black,
}) =>
    _baseTextStyle(
      fontSize: 14,
      fontWeight: mFontWeight,
      color: mColors,
    );

TextStyle mText18({
  FontWeight mFontWeight = FontWeight.w500,
  Color mColors = Colors.black,
}) =>
    _baseTextStyle(
      fontSize:18,
      fontWeight: mFontWeight,
      color: mColors,
    );


TextStyle mText16({
  FontWeight mFontWeight = FontWeight.w400,
  Color mColors = Colors.white,
}) =>
    _baseTextStyle(
      fontSize: 16,
      fontWeight: mFontWeight,
      color: mColors,
    );

TextStyle mText10({
  FontWeight mFontWeight = FontWeight.w500,
  Color mColors = Colors.grey,
}) =>
    _baseTextStyle(
      fontSize: 10,
      fontWeight: mFontWeight,
      color: mColors,
    );

TextStyle mText12({
  FontWeight mFontWeight = FontWeight.w400,
  Color mColors = Colors.grey,
}) =>
    _baseTextStyle(
      fontSize: 12,
      fontWeight: mFontWeight,
      color: mColors,
    );

TextStyle mText32({
  FontWeight mFontWeight = FontWeight.w700,
  Color mColors = Colors.black,
}) =>
    _baseTextStyle(
      fontSize: 32,
      fontWeight: mFontWeight,
      color: mColors,
    );

