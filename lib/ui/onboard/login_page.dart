import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:jaanor/ui/onboard/email_verification_page.dart';
import 'package:jaanor/ui/onboard/reset_password_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailAddressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isLoading = false;
  bool showPassword = false;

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
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: PrimaryButton(
              text: "Sign In",
              onClick: _proceedToVerification,
              //isEnabled: isLoading,
              size: Size((SizeConfig(context).screenW!) - 32, 50),
              color: AppResourses.appColors.primaryColor,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 16),
              child: GestureDetector(
                onTap: () {
                  _resetPassword();
                },
                child: Text.rich(
                  TextSpan(
                    text: 'Unable to Sign In? ',
                    style:
                        GoogleFonts.roboto(fontSize: 14, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                          text: 'Reset Password',
                          style: GoogleFonts.roboto(
                              fontSize: 14,
                              color: AppResourses.appColors.primaryColor,
                              decoration: TextDecoration.underline)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _resetPassword() {
    String emailAddress = _emailAddressController.text.trim();
    AppNavigate(context)
        .navigateWidgetPush(ResetPasswordPage(emailAddress: emailAddress));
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
              "Welcome Back",
              style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 32),
            child: Text(
              "Access your Jaanor account with email address and password",
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: TextFormField(
              controller: _emailAddressController,
              keyboardType: TextInputType.emailAddress,
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.outlinedDecoration("Email Address"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: TextFormField(
              controller: _passwordController,
              keyboardType: TextInputType.text,
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              decoration:
                  AppInputDecorator.passwordInputDecoration("Password", () {
                setState(() {
                  showPassword = !showPassword;
                });
              }, showPassword),
            ),
          ),
        ],
      ),
    );
  }

  void _proceedToVerification() {
    String emailAddress = _emailAddressController.text.trim();
    AppNavigate(context)
        .navigateWidgetPush(EmailVerificationPage(emailAddress: emailAddress));
  }
}
