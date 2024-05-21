import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/common/primary_button.dart';

class AppPopupDialog {
  BuildContext buildContext;
  AppPopupDialog({required this.buildContext});

  /*
   * @param 
   * present the dialog to the user with message without action
   * with param context
   */
  void presentDailog(String message,
      {String title = "Jaanor",
      String action = "OK",
      String cancelAction = "CANCEL",
      Function? onCompleted,
      Function? onCancelled}) {
    showCupertinoDialog(
        context: buildContext,
        barrierDismissible: true,
        builder: (context) {
          return AlertDialog(
            scrollable: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
            title: Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
            ),
            content: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              ),
            ),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        if (onCompleted != null) {
                          onCompleted();
                        }
                      },
                      child: Text(
                        action,
                        style: GoogleFonts.roboto(),
                      )),
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        if (onCancelled != null) {
                          onCancelled();
                        }
                      },
                      child: Text(
                        cancelAction,
                        style: GoogleFonts.roboto(color: Colors.grey),
                      ))
                ],
              )
            ],
          );
        });
  }

  Future<DateTime?> presentDatePicker(BuildContext context,
      {DateTime? initialDateTime, DateTime? lastDateTime}) async {
    DateTime now = DateTime.now();
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate:
          initialDateTime ?? DateTime(now.year - 20, now.month, now.day),
      firstDate: DateTime(1910),
      lastDate: lastDateTime ?? DateTime(now.year, now.month, now.day),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
              colorScheme: ColorScheme.light(
                  primary: AppResourses.appColors.primaryColor),
              primaryColor: AppResourses.appColors.primaryColor,
              primaryColorDark: AppResourses.appColors.primaryColor,
              splashColor: AppResourses.appColors.primaryColor),
          child: child!,
        );
      },
    );
    return pickedDate;
  }

  Future<TimeOfDay?> presentTimePicker(BuildContext context) async {
    TimeOfDay? pickedDate = await showTimePicker(
      initialTime: TimeOfDay.now(),
      context: context,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
              colorScheme: ColorScheme.light(
                  primary: AppResourses.appColors.primaryColor),
              primaryColor: AppResourses.appColors.primaryColor,
              primaryColorDark: AppResourses.appColors.primaryColor,
              splashColor: AppResourses.appColors.primaryColor),
          child: child!,
        );
      },
    );
    return pickedDate;
  }

  void presentMessageView(
    BuildContext context,
    String title,
    String action, {
    String? message = "",
    Function()? actionTaken,
  }) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                child: Text(
                  title,
                  style: GoogleFonts.roboto(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16.0),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                child: Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(fontSize: 16),
                ),
              ),
              const SizedBox(height: 32.0),
              SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                  child: PrimaryButton(
                    text: action,
                    color: AppResourses.appColors.primaryColor,
                    onClick: () {
                      actionTaken!();
                      Navigator.of(context).pop();
                    },
                    size: const Size.fromHeight(44),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
