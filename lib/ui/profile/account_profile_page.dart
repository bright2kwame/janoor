import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/auth/auth_call.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/persistence/shared_preference_module.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:line_icons/line_icons.dart';
import 'package:simple_toast_message/simple_toast.dart';

class AccountProfilePage extends StatefulWidget {
  const AccountProfilePage({Key? key}) : super(key: key);

  @override
  State<AccountProfilePage> createState() => _AccountProfilePageState();
}

class _AccountProfilePageState extends State<AccountProfilePage> {
  final AuthCall authCall = GetIt.instance.get<AuthCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  final SharedPreferenceModule preferenceModule =
      GetIt.instance.get<SharedPreferenceModule>();
  late UserItem? userItem;
  bool isLoading = false;
  bool showPassword = false;

  @override
  void initState() {
    userItem = null;
    userItemProvider.list().then((value) {
      setState(() {
        userItem = value.first;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
    super.initState();
  }

  void _uiReady(BuildContext buildContext) {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.subBar(
        leadingAction: () {
          Navigator.of(context).pop();
        },
        title: "Profile",
      ),
      body: userItem == null ? Container() : _parentView(),
    );
  }

  Widget _parentView() {
    return SingleChildScrollView(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppProgressIndicator().inderminateProgress(isLoading),
        _profileView(),
        _profileItem("Profile Information"),
        _profileSubItem("Full Name", userItem?.fullName ?? "", false,
            onTap: () {
          _presentNameChange();
        },
            leadingIcon: LineIcons.userAlt,
            trailingIcon: Icons.arrow_forward_ios),
        _profileSubItem("Email address", userItem?.email ?? "", false,
            leadingIcon: LineIcons.userGraduate),
        _profileSubItem("Phone number", userItem?.phoneNumber ?? "", false,
            onTap: () {
          _presentNumberInput();
        }, leadingIcon: LineIcons.phone, trailingIcon: Icons.arrow_forward_ios),
        _profileSubItem(
          "Invitation Code",
          userItem?.inviteCode ?? "",
          false,
          onTap: () {
            _presentCodeShare();
          },
          trailingIcon: LineIcons.share,
          leadingIcon: LineIcons.code,
        ),
        _profileItem("Security"),
        _profileSubItem("Password", "*******", false, onTap: () {
          _presentPasswordChange();
        },
            leadingIcon: LineIcons.userShield,
            trailingIcon: Icons.arrow_forward_ios),
        _profileSubItem("Remove Account", "request account delete", false,
            onTap: () {
          _presentAccountDelete();
        },
            leadingIcon: LineIcons.archive,
            trailingIcon: Icons.arrow_forward_ios),
      ],
    ));
  }

  void _startProfileUpdate(Map<String, dynamic> data) {
    var request =
        ApiRequest(url: AppResourses.appStrings.userProfileUrl, data: data);
    setState(() {
      isLoading = true;
    });
    authCall.updateUser(request).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((value) {
      SimpleToast.showSuccessToast(context, "Jaanor", "Updated successfully");
      setState(() {
        userItem = value;
      });
      _updateUserModel(data);
    }).onError((error, stackTrace) {
      AppPopupDialog(buildContext: context).presentDailog(error.toString());
    });
  }

  Future<void> _updateUserModel(Map<String, dynamic> data) async {
    await userItemProvider.updatePartial(data);
  }

  void _presentNumberInput() {}

  void _presentPasswordChange() {
    final TextEditingController paswordController = TextEditingController();
    final TextEditingController confirmController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  "Enter information below",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor),
                ),
              ),
              Container(
                height: 0.5,
                margin: const EdgeInsets.only(left: 0, right: 0, bottom: 16),
                color: Colors.grey.withAlpha(100),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
                child: TextFormField(
                  controller: paswordController,
                  keyboardType: TextInputType.text,
                  obscureText: true,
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
                padding: const EdgeInsets.only(
                  top: 32,
                ),
                child: TextFormField(
                  controller: confirmController,
                  keyboardType: TextInputType.text,
                  obscureText: true,
                  style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
                  decoration: AppInputDecorator.passwordInputDecoration(
                      "Confirm Password", () {
                    setState(() {
                      showPassword = !showPassword;
                    });
                  }, showPassword),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 64),
                child: PrimaryButton(
                  text: "Change Password",
                  onClick: () {
                    Navigator.of(context).pop();
                    String passowrd = paswordController.text.trim();
                    String passwordAgain = confirmController.text.trim();
                    if (passowrd.isNotEmpty || passwordAgain.isNotEmpty) {}
                  },
                  size: Size((SizeConfig(context).screenW!) - 16, 50),
                  color: AppResourses.appColors.primaryColor,
                ),
              ),
              const SafeArea(
                child: SizedBox(height: 32.0),
              ),
            ],
          ),
        );
      },
    );
  }

  void _presentNameChange() {
    AppPopupDialog(buildContext: context).singleInputBottomView(
        context, "Update Profile Information", "Full Name", (String input) {
      _startProfileUpdate({"full_name": input});
    });
  }

  void _presentCodeShare() {
    String code = userItem?.inviteCode ?? "";
    AppPopupDialog(buildContext: context).startSharingContent(
        "I use JAANOR to manage all my recurring orders and purchases. Download here and use my invite code: $code");
  }

  void _presentAccountDelete() {
    AppPopupDialog(buildContext: context).presentDailog(
        "Requesting to remove your Jaanor account. This may take up 5 days. You will have to create a new account next time want to use Jaanor.",
        onCompleted: () {});
  }

  Widget _profileSubItem(String title, String subTitle, bool status,
      {Function? onTap,
      IconData? leadingIcon = LineIcons.checkSquare,
      IconData? trailingIcon}) {
    return Column(
      children: [
        ListTile(
          onTap: onTap != null
              ? () {
                  onTap();
                }
              : null,
          leading: Icon(
            leadingIcon,
            color: Colors.grey,
          ),
          title: Text(
            title,
            style: GoogleFonts.montserrat(fontSize: 16, color: Colors.grey),
          ),
          subtitle: Text(
            subTitle,
            style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
          ),
          trailing: trailingIcon != null
              ? Icon(
                  trailingIcon,
                  color: Colors.black,
                  size: 16,
                )
              : null,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 2, left: 12, right: 12),
          child: Divider(
            height: 2,
            color: Colors.grey.withAlpha(100),
          ),
        )
      ],
    );
  }

  Widget _profileItem(String title) {
    return Column(
      children: [
        ListTile(
          title: Text(
            title,
            style: GoogleFonts.montserrat(fontSize: 16),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 2, left: 12, right: 12),
          child: Divider(
            height: 2,
            color: Colors.grey.withAlpha(100),
          ),
        )
      ],
    );
  }

  Widget _profileView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipOval(
          child: Container(
            width: 80,
            height: 80,
            color: AppResourses.appColors.secondaryColor,
            child: Center(
              child: Text(
                  userItem != null
                      ? userItem!.fullName.toString().characters.first
                      : "n/a",
                  style: GoogleFonts.montserrat(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("${userItem!.fullName}",
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black)),
        ),
      ],
    );
  }
}
