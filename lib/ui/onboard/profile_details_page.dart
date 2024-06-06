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
import 'package:jaanor/ui/common/validation_util.dart';
import 'package:jaanor/ui/onboard/email_verification_page.dart';
import 'package:simple_toast_message/simple_toast.dart';

class ProfileDetailsPage extends StatefulWidget {
  const ProfileDetailsPage({super.key});

  @override
  State<ProfileDetailsPage> createState() => _ProfileDetailsPageState();
}

class _ProfileDetailsPageState extends State<ProfileDetailsPage> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailAddressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordAgainController =
      TextEditingController();
  var authCall = GetIt.instance.get<AuthCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  final SharedPreferenceModule preferenceModule =
      GetIt.instance.get<SharedPreferenceModule>();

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
            title: "Create Account",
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
              text: "Create Account",
              onClick: _proceedToVerification,
              size: Size((SizeConfig(context).screenW!) - 32, 50),
              color: AppResourses.appColors.primaryColor,
            ),
          ),
        )
      ],
    );
  }

  Widget _mainView() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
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
              "Get Started",
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 32),
            child: Text(
              "Join Jaanor with your name and email address. Remember you will need your password again.",
              style: GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: TextFormField(
              controller: _fullNameController,
              keyboardType: TextInputType.text,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.outlinedDecoration("Full Name"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: TextFormField(
              controller: _emailAddressController,
              keyboardType: TextInputType.emailAddress,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.outlinedDecoration("Email Address"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: TextFormField(
              controller: _passwordController,
              keyboardType: TextInputType.text,
              obscureText: showPassword,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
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
              obscureText: showPassword,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.passwordInputDecoration(
                  "Password Again", () {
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
    String password = _passwordController.text.trim();
    String passwordAgain = _passwordAgainController.text.trim();
    String name = _fullNameController.text.trim();

    if (emailAddress.isEmpty || password.isEmpty || name.isEmpty) {
      SimpleToast.showErrorToast(context, "Required fields",
          "Provide all the required fields and proceed");
      return;
    }

    if (!ValidationUtil.isValidEmail(emailAddress)) {
      SimpleToast.showErrorToast(
          context, "Jaanor", "Provide a valid email address and proceed");
      return;
    }

    if (password != passwordAgain) {
      SimpleToast.showErrorToast(
          context, "Password match", "Password does not appear to match");
      return;
    }

    _connectToServer(name, emailAddress, password);
  }

  void _connectToServer(String name, String email, String password) {
    setState(() {
      isLoading = true;
    });

    var authRequest = ApiRequest(
        url: AppResourses.appStrings.userRegisterUrl,
        data: {
          "full_name": name,
          "phone_number": "",
          "email": email,
          "password": password
        });
    authCall.signUp(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      _progressToVerify(result);
    }).onError((error, stackTrace) {
      _handleError(error as ApiException);
    });
  }

  void _handleError(ApiException exception) {
    AppPopupDialog(buildContext: context)
        .presentDailog(exception.message.toString(), onCompleted: () {
      if (exception.code == 102) {}
    });
  }

  Future<void> _progressToVerify(UserItem userItem) async {
    await userItemProvider.insert(userItem);
    preferenceModule.saveUserData(userItem.authToken!);
    // ignore: use_build_context_synchronously
    AppNavigate(context).navigateAndDismissAll(
        EmailVerificationPage(emailAddress: userItem.email!));
  }
}
