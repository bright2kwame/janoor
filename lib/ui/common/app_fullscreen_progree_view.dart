import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_resources.dart';

class AppFullScreenProgressView extends StatelessWidget {
  final String message;
  const AppFullScreenProgressView({Key? key, required this.message})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircularProgressIndicator(
          color: AppResourses.appColors.secondaryColor,
          valueColor: AlwaysStoppedAnimation<Color>(
              AppResourses.appColors.primaryColor),
        ),
        const SizedBox(
          height: 50,
        ),
        Text(
          message,
          textAlign: TextAlign.center,
          style: GoogleFonts.montserrat(
              fontSize: 16, color: AppResourses.appColors.darkColor),
        ),
      ],
    ));
  }
}
