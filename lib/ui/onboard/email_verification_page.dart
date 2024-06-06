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
import 'package:jaanor/ui/common/app_fullscreen_progree_view.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/onboard/email_verified_page.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:jaanor/ui/common/verification_pin_view.dart';
import 'package:simple_toast_message/simple_toast.dart';

class EmailVerificationPage extends StatefulWidget {
  final String emailAddress;
  const EmailVerificationPage({super.key, required this.emailAddress});

  @override
  State<EmailVerificationPage> createState() => _EmailVerificationPageState();
}

class _EmailVerificationPageState extends State<EmailVerificationPage> {
  bool isLoading = false;
  String verificationCode = "";
  var authCall = GetIt.instance.get<AuthCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();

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
          title: "Verification",
          closingAction: () {
            if (Navigator.canPop(context)) {
              Navigator.of(context).pop();
            }
          }),
      backgroundColor: AppResourses.appColors.whiteColor,
      body: isLoading
          ? const AppFullScreenProgressView(message: "")
          : _parentView(),
    );
  }

  Widget _parentView() {
    return Column(
      children: [
        Expanded(child: _mainView()),
        SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: GestureDetector(
              onTap: _resendOTPCode,
              child: Text.rich(
                textAlign: TextAlign.center,
                TextSpan(
                  text: 'Didn’t get this code? ',
                  style: GoogleFonts.montserrat(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.normal),
                  children: <TextSpan>[
                    TextSpan(
                        text: 'Resend code',
                        style: GoogleFonts.montserrat(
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
              style: GoogleFonts.montserrat(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Text.rich(
                textAlign: TextAlign.center,
                TextSpan(
                  text: 'Add verification code sent to your email address: ',
                  style: GoogleFonts.montserrat(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.normal),
                  children: <TextSpan>[
                    TextSpan(
                        text: widget.emailAddress,
                        style: GoogleFonts.montserrat(
                            fontSize: 14,
                            color: AppResourses.appColors.darkColor,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              )),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 32),
            child: VerificationPinView(
              textChange: (String code) {
                verificationCode = code;
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
            child: PrimaryButton(
              text: "Verify Account",
              onClick: _proceedToNext,
              size: Size((SizeConfig(context).screenW!) - 32, 50),
              color: AppResourses.appColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  void _proceedToNext() {
    if (verificationCode.length != 4) {
      SimpleToast.showErrorToast(context, "Required fields",
          "Provide verification code that was sent to your email");
      return;
    }

    _connectToServer();
  }

  void _connectToServer() {
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(
        url: AppResourses.appStrings.validateOtpUrl,
        data: {"email": widget.emailAddress, "unique_code": verificationCode});
    authCall.verifyAccount(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      _proceedToSucessPage(result);
    }).onError((error, stackTrace) {
      _handleError((error as ApiException).message);
    });
  }

  void _resendOTPCode() {
    setState(() {
      isLoading = true;
    });
    var authRequest =
        ApiRequest(url: AppResourses.appStrings.resendOTPUrl, data: {
      "email": widget.emailAddress,
    });
    authCall.resendCode(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      _handleError(
        result.result ?? "Verification code sent successfully",
      );
    }).onError((error, stackTrace) {
      _handleError((error as ApiException).message);
    });
  }

  void _handleError(String message) {
    AppPopupDialog(buildContext: context)
        .presentDailog(message, onCompleted: () {});
  }

  Future<void> _proceedToSucessPage(UserItem userItem) async {
    await userItemProvider.update(userItem);
    // ignore: use_build_context_synchronously
    AppNavigate(context).navigateWidgetPush(const EmailVerifiedPage());
  }
}
