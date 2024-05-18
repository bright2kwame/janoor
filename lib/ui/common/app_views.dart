import 'package:flutter/material.dart';

class AppViews {
  //present case on empty views to users

  Widget borderredView(Widget innerView,
      {Color? boderColor = Colors.grey, double? borderWidth = 0.5}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(0),
          border: Border.all(color: boderColor!, width: borderWidth!)),
      child: innerView,
    );
  }
}
