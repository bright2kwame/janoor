import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:line_icons/line_icons.dart';

class AppInputDecorator {
  static TextStyle textStyle = GoogleFonts.montserrat(
      color: Colors.grey, fontWeight: FontWeight.normal, fontSize: 16);

  static TextStyle helperTextStyle = GoogleFonts.montserrat(
      color: Colors.grey, fontWeight: FontWeight.normal, fontSize: 16);

  static TextStyle darkHelperTextStyle = GoogleFonts.montserrat(
      color: Colors.black, fontWeight: FontWeight.normal, fontSize: 16);

  static EdgeInsets contentPadding = const EdgeInsets.all(12.0);

  static InputDecoration underlineDecoration(String hint,
      {EdgeInsets? contentPadding = const EdgeInsets.all(12.0),
      TextStyle? textStyle}) {
    return InputDecoration(
      hintStyle: textStyle,
      labelText: hint,
      labelStyle: textStyle ?? helperTextStyle,
      helperStyle: textStyle ?? helperTextStyle,
      contentPadding: contentPadding,
      floatingLabelAlignment: FloatingLabelAlignment.center,
      counterText: "",
      filled: true,
      fillColor: Colors.transparent,
      focusedBorder: const UnderlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey, width: 1.0),
      ),
      enabledBorder: const UnderlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey, width: 1.5),
      ),
      border: const UnderlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey, width: 1.0),
      ),
    );
  }

  static InputDecoration outlinedDecoration(String hint,
      {EdgeInsets? contentPadding = const EdgeInsets.all(16.0),
      TextStyle? textStyle,
      bool? alignHintLeft = true}) {
    return InputDecoration(
      hintStyle: textStyle,
      labelText: hint,
      labelStyle: textStyle ?? helperTextStyle,
      helperStyle: textStyle ?? helperTextStyle,
      contentPadding: contentPadding,
      floatingLabelAlignment: alignHintLeft!
          ? FloatingLabelAlignment.start
          : FloatingLabelAlignment.center,
      counterText: "",
      filled: true,
      isCollapsed: true,
      isDense: true,
      alignLabelWithHint: true,
      fillColor: Colors.transparent,
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey, width: 1.2),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey, width: 1),
      ),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey, width: 1),
      ),
    );
  }

  static InputDecoration pickerInputDecoration(String hint, Function actionDone,
      {IconData? pickerIcon,
      EdgeInsets? contentPadding = const EdgeInsets.all(16.0),
      TextStyle? textStyle,
      bool? alignHintLeft = true}) {
    return InputDecoration(
      contentPadding: contentPadding,
      labelStyle: helperTextStyle,
      helperStyle: helperTextStyle,
      counterText: "",
      alignLabelWithHint: true,
      fillColor: Colors.transparent,
      suffixIcon: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: InkWell(
          onTap: () => {actionDone()},
          child: Icon(
            pickerIcon ?? LineIcons.businessTime,
            size: 16,
          ),
        ),
      ),
      hintStyle: textStyle,
      labelText: hint,
      floatingLabelAlignment: alignHintLeft!
          ? FloatingLabelAlignment.start
          : FloatingLabelAlignment.center,
      filled: true,
      isCollapsed: true,
      isDense: true,
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.black, width: 1.2),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey),
      ),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey),
      ),
    );
  }

  static InputDecoration searchInputDecoration(String hint, Function actionDone,
      {IconData? trailingIcon, IconData? leadingIcon}) {
    return InputDecoration(
      contentPadding: contentPadding,
      suffixIcon: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: IconButton(
          onPressed: () {
            actionDone();
          },
          icon: Icon(
            trailingIcon ?? Icons.close,
            size: 16,
            color: Colors.grey,
          ),
        ),
      ),
      prefixIcon: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Icon(
          leadingIcon ?? LineIcons.search,
          size: 16,
          color: Colors.grey,
        ),
      ),
      counterText: "",
      alignLabelWithHint: true,
      hintStyle: textStyle,
      labelText: hint,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      labelStyle: helperTextStyle,
      helperStyle: helperTextStyle,
      enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(
            color: Colors.grey,
            width: 0.5,
          )),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(
          color: Colors.grey,
          width: 0.6,
        ),
      ),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(
          color: Colors.grey,
          width: 0.2,
        ),
      ),
    );
  }

  static InputDecoration passwordInputDecoration(
      String hint, Function toggle, bool showPassword) {
    return InputDecoration(
      labelStyle: helperTextStyle,
      helperStyle: helperTextStyle,
      alignLabelWithHint: true,
      counterText: "",
      contentPadding: contentPadding,
      suffixIcon: GestureDetector(
        onTap: () => {toggle()},
        child: Icon(
          showPassword ? LineIcons.eyeSlash : LineIcons.eye,
          color: Colors.grey,
        ),
      ),
      hintStyle: textStyle,
      labelText: hint,
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey, width: 1.2),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey, width: 1),
      ),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(0)),
        borderSide: BorderSide(color: Colors.grey, width: 1),
      ),
    );
  }
}
