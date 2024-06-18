import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_resources.dart';

class CustomAppBar {
  static AppBar onBoardBar({
    String? title,
    Widget? action,
    Color? backgroundColor,
    Function? closingAction,
  }) {
    return AppBar(
      leading: IconButton(
          onPressed: closingAction == null
              ? null
              : () {
                  closingAction();
                },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          )),
      title: title != null
          ? Text(title,
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppResourses.appColors.darkColor))
          : null,
      backgroundColor: backgroundColor ?? AppResourses.appColors.background,
      centerTitle: true,
      surfaceTintColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      actions: action == null ? [] : [action],
    );
  }

  static AppBar leaderClosingBar(String title,
      {Function? closingAction, Color? backgroundColor}) {
    return AppBar(
      leading: IconButton(
          onPressed: () {
            closingAction!();
          },
          icon: const Icon(Icons.close)),
      title: Text(
        title,
        style: GoogleFonts.montserrat(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppResourses.appColors.darkColor),
      ),
      automaticallyImplyLeading: false,
      surfaceTintColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      backgroundColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      centerTitle: true,
    );
  }

  static AppBar trailingClosingBar(String title,
      {Function? closingAction, Color? backgroundColor}) {
    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.montserrat(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppResourses.appColors.darkColor),
      ),
      surfaceTintColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      backgroundColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      centerTitle: true,
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
            onPressed: () {
              closingAction!();
            },
            icon: const Icon(Icons.close)),
      ],
    );
  }

  static AppBar blankBar({
    String? title,
    Color? backgroundColor,
    Color? textColor = Colors.black,
  }) {
    return AppBar(
      title: title != null
          ? Text(
              title,
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppResourses.appColors.darkColor),
            )
          : null,
      surfaceTintColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      backgroundColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      centerTitle: true,
    );
  }

  static AppBar subBar(
      {String? title,
      List<Widget>? actions,
      Color? backgroundColor,
      Color? textColor = Colors.black,
      Function? leadingAction}) {
    return AppBar(
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios,
          color: textColor,
        ),
        onPressed: leadingAction == null
            ? null
            : () {
                leadingAction();
              },
      ),
      title: title != null
          ? Text(
              title,
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppResourses.appColors.darkColor),
            )
          : null,
      surfaceTintColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      backgroundColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      centerTitle: true,
      actions: actions ?? [],
    );
  }

  static AppBar mainBar(
      {List<Widget>? actions,
      Color? backgroundColor,
      Color? textColor = Colors.black,
      String? title = "JANOR"}) {
    return AppBar(
      scrolledUnderElevation: 1.0,
      elevation: 0.5,
      leadingWidth: 50,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: SvgPicture.asset(
          AppResourses.appImages.whiteIcon,
          height: 32,
          width: 32,
          colorFilter: ColorFilter.mode(
              AppResourses.appColors.primaryColor, BlendMode.srcIn),
        ),
      ),
      shadowColor: AppResourses.appColors.darkColor,
      title: Text(
        (title ?? AppResourses.appStrings.appName).toUpperCase(),
        style: GoogleFonts.montserrat(
            fontSize: 18,
            fontWeight: FontWeight.normal,
            color: AppResourses.appColors.primaryColor),
      ),
      surfaceTintColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      backgroundColor: backgroundColor ?? AppResourses.appColors.whiteColor,
      centerTitle: true,
      actions: actions ?? [],
    );
  }
}
