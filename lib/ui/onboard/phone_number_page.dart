import 'package:flutter/material.dart';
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
import 'package:jaanor/ui/onboard/invitation_code_page.dart';
import 'package:simple_toast_message/simple_toast.dart';

class PhoneNumberPage extends StatefulWidget {
  const PhoneNumberPage({super.key});

  @override
  State<PhoneNumberPage> createState() => _PhoneNumberPageState();
}

class _PhoneNumberPageState extends State<PhoneNumberPage> {
  final TextEditingController _phoneNumberController = TextEditingController();
  bool isLoading = false;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar.onBoardBar(
            title: "Update Profile",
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
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: PrimaryButton(
              text: "Save Phone Number",
              onClick: _savePhoneNumber,
              size: Size((SizeConfig(context).screenW!) - 32, 50),
              color: AppResourses.appColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  void _savePhoneNumber() {
    String phone = _phoneNumberController.text.trim();

    if (phone.length != 10) {
      SimpleToast.showErrorToast(context, "Required fields",
          "Provide all the required fields and proceed");
      return;
    }

    _connectToServer(phone);
  }

  void _connectToServer(String phone) {
    setState(() {
      isLoading = true;
    });
    var authRequest =
        ApiRequest(url: AppResourses.appStrings.userProfileUrl, data: {
      "phone_number": "+233$phone",
    });
    authCall.updateUser(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      _progressToBasket(result);
    }).onError((error, stackTrace) {
      _handleError(error as ApiException);
    });
  }

  void _handleError(ApiException exception) {
    AppPopupDialog(buildContext: context)
        .presentDailog(exception.message.toString(), onCompleted: () {});
  }

  Future<void> _progressToBasket(UserItem userItem) async {
    await userItemProvider.insert(userItem);
    // ignore: use_build_context_synchronously
    AppNavigate(context).navigateAndDismissAll(const InvitationCodePage());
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
              "Phone Number",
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
                      'Great job on your account setup, just so we can reach you easily please update your phone number. ',
                  style:
                      GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
                  children: <TextSpan>[
                    TextSpan(
                        text:
                            'We promise to only call you if it is really needed.',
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
              controller: _phoneNumberController,
              keyboardType: TextInputType.phone,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.outlinedDecoration("Phone number"),
            ),
          ),
        ],
      ),
    );
  }
}
