import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/api_exception.dart';
import 'package:jaanor/api/auth/auth_call.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/common/app_fullscreen_progree_view.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:jaanor/ui/onboard/password_reset_done.dart';

class ResetPasswordPage extends StatefulWidget {
  final String emailAddress;
  const ResetPasswordPage({super.key, required this.emailAddress});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordAgainController =
      TextEditingController();

  bool isLoading = false;
  bool showPassword = false;

  var authCall = GetIt.instance.get<AuthCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {
    _initPasswordReset();
  }

  void _initPasswordReset() {
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(
        url: AppResourses.appStrings.initResetUserPasswordUrl,
        data: {"email": widget.emailAddress});
    authCall.initResetPassword(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      _handleMessage(result.result ?? "");
    }).onError((error, stackTrace) {
      _handleMessage((error as ApiException).message);
    });
  }

  void _finalPasswordReset(String email, String code, String password) {
    setState(() {
      isLoading = true;
    });

    var authRequest = ApiRequest(
        url: AppResourses.appStrings.resetUserPasswordUrl,
        data: {
          "email": widget.emailAddress,
          "unique_code": code,
          "new_password": password
        });
    authCall.resetPassword(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      AppNavigate(context).navigateWidgetPush(const PasswordResetDonePage());
    }).onError((error, stackTrace) {
      _handleMessage((error as ApiException).message);
    });
  }

  void _handleMessage(String message) {
    AppPopupDialog(buildContext: context)
        .presentDailog(message, onCompleted: () {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar.onBoardBar(
            backgroundColor: Colors.white,
            title: "Reset Password",
            closingAction: () {
              Navigator.of(context).pop();
            }),
        backgroundColor: AppResourses.appColors.whiteColor,
        body: !isLoading
            ? _parentView()
            : const AppFullScreenProgressView(message: ""));
  }

  Widget _parentView() {
    return Column(
      children: [
        Expanded(child: _mainView()),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: PrimaryButton(
              text: "Reset Password",
              onClick: _proceedToVerification,
              //isEnabled: isLoading,
              size: Size((SizeConfig(context).screenW!) - 32, 50),
              color: AppResourses.appColors.primaryColor,
            ),
          ),
        ),
      ],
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
              "Reset Password",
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
              controller: _codeController,
              keyboardType: TextInputType.text,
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
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: TextFormField(
              controller: _passwordAgainController,
              keyboardType: TextInputType.text,
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.passwordInputDecoration(
                  "Confirm Password", () {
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
    String code = _codeController.text.trim();
    String password = _passwordController.text.trim();
    String passwordAgain = _passwordAgainController.text.trim();

    if (code.isEmpty || password.isEmpty || passwordAgain.isEmpty) {
      return;
    }

    if (password != passwordAgain) {
      return;
    }

    _finalPasswordReset(widget.emailAddress, code, password);
  }
}
