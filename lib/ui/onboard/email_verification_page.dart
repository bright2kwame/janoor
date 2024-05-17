import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/onboard/email_verified_page.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:jaanor/ui/common/verification_pin_view.dart';

class EmailVerificationPage extends StatefulWidget {
  final String emailAddress;
  const EmailVerificationPage({super.key, required this.emailAddress});

  @override
  State<EmailVerificationPage> createState() => _EmailVerificationPageState();
}

class _EmailVerificationPageState extends State<EmailVerificationPage> {
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.onBoardBar(
          backgroundColor: Colors.white,
          closingAction: () {
            Navigator.of(context).pop();
          }),
      backgroundColor: AppResourses.appColors.whiteColor,
      body: Column(
        children: [
          Expanded(child: _mainView()),
          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: GestureDetector(
                onTap: _proceedToSucessPage,
                child: Text.rich(
                  textAlign: TextAlign.center,
                  TextSpan(
                    text: 'Didn’t get this code? ',
                    style: GoogleFonts.roboto(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.normal),
                    children: <TextSpan>[
                      TextSpan(
                          text: 'Resend code',
                          style: GoogleFonts.roboto(
                              fontSize: 16,
                              color: AppResourses.appColors.primaryColor,
                              fontWeight: FontWeight.normal)),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _mainView() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: SvgPicture.asset(
              AppResourses.appImages.whiteIcon,
              height: 100,
              width: 100,
              colorFilter: ColorFilter.mode(
                  AppResourses.appColors.primaryColor, BlendMode.srcIn),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            child: Text(
              "Verify Account",
              style: GoogleFonts.roboto(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            child: Text(
              "Add verification code sent to your email address",
              style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 32),
            child: VerificationPinView(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
            child: PrimaryButton(
              text: "Continue",
              onClick: _proceedToSucessPage,
              isEnabled: isLoading,
              size: Size((SizeConfig(context).screenW!) - 32, 50),
              color: AppResourses.appColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  void _proceedToSucessPage() {
    AppNavigate(context).navigateWidgetPush(const EmailVerifiedPage());
  }
}
