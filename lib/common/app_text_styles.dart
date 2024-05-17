import 'package:flutter/material.dart';
import 'package:jaanor/common/app_strings.dart';

class AppTextStyles {
  TextStyle textStyleGothicC(double fontSize,
      {Color? fontColor = Colors.black,
      FontWeight? weight = FontWeight.normal,
      bool? underline = false}) {
    TextStyle textStyle = TextStyle(
        fontSize: fontSize,
        color: fontColor,
        fontWeight: weight,
        fontFamily: AppStrings().dharmaGothicM,
        decoration:
            underline! ? TextDecoration.underline : TextDecoration.none);

    return textStyle;
  }

  TextStyle buttonGothicCTextStyle(double fontSize,
      {Color? fontColor = Colors.black}) {
    TextStyle textStyle = TextStyle(
        fontSize: fontSize,
        color: fontColor,
        fontWeight: FontWeight.bold,
        fontFamily: AppStrings().dharmaGothicM);
    return textStyle;
  }
}
