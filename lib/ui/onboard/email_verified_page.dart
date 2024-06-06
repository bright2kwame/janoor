import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:jaanor/ui/onboard/phone_number_page.dart';

class EmailVerifiedPage extends StatefulWidget {
  const EmailVerifiedPage({super.key});

  @override
  State<EmailVerifiedPage> createState() => _EmailVerifiedPageState();
}

class _EmailVerifiedPageState extends State<EmailVerifiedPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppResourses.appColors.whiteColor,
      body: Column(
        children: [
          Expanded(child: _mainView()),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: PrimaryButton(
                text: "Proceed",
                onClick: _proceedToPinSetup,
                size: Size((SizeConfig(context).screenW!) - 32, 50),
                color: AppResourses.appColors.primaryColor,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _mainView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Image.asset(
            AppResourses.appImages.mailCheckInbox,
            height: 40,
            width: 40,
            color: AppResourses.appColors.primaryColor,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            "Email Verified",
            style: GoogleFonts.montserrat(
                fontSize: 18,
                color: AppResourses.appColors.primaryColor,
                fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Your email has been verified.\nProceed to complete setup and enjoy the new shopping experience",
            textAlign: TextAlign.center,
            style: GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
          ),
        ),
      ],
    );
  }

  void _proceedToPinSetup() {
    AppNavigate(context).navigateWidgetPush(const PhoneNumberPage());
  }
}
