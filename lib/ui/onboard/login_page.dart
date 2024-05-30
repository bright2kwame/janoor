import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/api_exception.dart';
import 'package:jaanor/api/auth/auth_call.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/persistence/shared_preference_module.dart';
import 'package:jaanor/ui/common/app_fullscreen_progree_view.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:jaanor/ui/main/home_tab_page.dart';
import 'package:jaanor/ui/onboard/reset_password_page.dart';
import 'package:simple_toast_message/simple_toast.dart';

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
  var authCall = GetIt.instance.get<AuthCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  final SharedPreferenceModule preferenceModule =
      GetIt.instance.get<SharedPreferenceModule>();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {}

  void _login() {
    String emailAddress = _emailAddressController.text.trim();
    String password = _passwordController.text.trim();

    if (emailAddress.isEmpty || password.isEmpty) {
      SimpleToast.showErrorToast(context, "Required fields",
          "Provide all the required fields and proceed");
      return;
    }

    _connectToServer(emailAddress, password);
  }

  void _connectToServer(String email, String password) {
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(
        url: AppResourses.appStrings.userLoginUrl,
        data: {"email": email, "password": password});
    authCall.signIn(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      _progressToHome(result);
    }).onError((error, stackTrace) {
      _handleError(error as ApiException);
    });
  }

  Future<void> _progressToHome(UserItem userItem) async {
    await userItemProvider.insert(userItem);
    preferenceModule.saveUserData(userItem.authToken!);
    // ignore: use_build_context_synchronously
    AppNavigate(context).navigateAndDismissAll(const HomeTabPage());
  }

  void _handleError(ApiException exception) {
    AppPopupDialog(buildContext: context)
        .presentDailog(exception.message.toString(), onCompleted: () {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar.onBoardBar(
            backgroundColor: Colors.white,
            title: "Login",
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
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: PrimaryButton(
            text: "Sign In",
            onClick: _login,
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
                  style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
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
              obscureText: showPassword,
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
    String _ = _emailAddressController.text.trim();
    String __ = _passwordController.text.trim();
    AppNavigate(context).navigateWidgetPush(HomeTabPage());
  }
}
