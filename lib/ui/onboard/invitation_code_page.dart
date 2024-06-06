import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/api_exception.dart';
import 'package:jaanor/api/auth/auth_call.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/ui/basket/onboard_mall_page.dart';
import 'package:jaanor/ui/common/app_fullscreen_progree_view.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';

class InvitationCodePage extends StatefulWidget {
  const InvitationCodePage({super.key});

  @override
  State<InvitationCodePage> createState() => _InvitationCodePageState();
}

class _InvitationCodePageState extends State<InvitationCodePage> {
  final TextEditingController _inviteCodeController = TextEditingController();
  bool isLoading = false;
  var authCall = GetIt.instance.get<AuthCall>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar.onBoardBar(
            title: "Invitation Code",
            backgroundColor: Colors.white,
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
            text: "Apply Invitation Code",
            onClick: _saveInvitation,
            size: Size((SizeConfig(context).screenW!) - 32, 50),
            color: AppResourses.appColors.primaryColor,
          ),
        ),
        SafeArea(
          child: GestureDetector(
            onTap: _progressToBasket,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Text.rich(
                TextSpan(
                  text: 'Don\'t have invitation code? ',
                  style: GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
                  children: <TextSpan>[
                    TextSpan(
                        text: 'Skip Now',
                        style: GoogleFonts.montserrat(
                          fontSize: 14,
                          color: AppResourses.appColors.primaryColor,
                        )),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _saveInvitation() {
    String code = _inviteCodeController.text.trim();

    if (code.isEmpty) {
      _progressToBasket();
      return;
    }

    _connectToServer(code);
  }

  void _connectToServer(String code) {
    setState(() {
      isLoading = true;
    });
    var authRequest =
        ApiRequest(url: AppResourses.appStrings.userValidateUrl, data: {
      "invite_code": code,
    });
    authCall.validateReferralCode(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      _progressToBasket();
    }).onError((error, stackTrace) {
      _handleError(error as ApiException);
    });
  }

  void _handleError(ApiException exception) {
    AppPopupDialog(buildContext: context)
        .presentDailog(exception.message.toString(), onCompleted: () {});
  }

  void _progressToBasket() {
    AppNavigate(context).navigateAndDismissAll(const OnboardMallPage());
  }

  Widget _mainView() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 32),
            child: Text(
              "Invitation Code",
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 32),
            child: Padding(
              padding: const EdgeInsets.only(top: 0, bottom: 16),
              child: Text.rich(
                TextSpan(
                  text:
                      'A lot of people found value in using Jaanor and have invited others as well. ',
                  style:
                      GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
                  children: <TextSpan>[
                    TextSpan(
                        text:
                            'If you have been invited here by someone, enter the invitation code that they shared with you.',
                        style: GoogleFonts.montserrat(
                          fontSize: 14,
                          color: AppResourses.appColors.grayColor,
                        )),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: TextFormField(
              controller: _inviteCodeController,
              keyboardType: TextInputType.text,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
              decoration:
                  AppInputDecorator.outlinedDecoration("Invitation Code"),
            ),
          ),
        ],
      ),
    );
  }
}
