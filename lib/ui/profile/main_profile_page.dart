import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/persistence/shared_preference_module.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/app_views.dart';
import 'package:jaanor/ui/onboard/splash_page.dart';
import 'package:line_icons/line_icons.dart';

class MainProfilePage extends StatefulWidget {
  const MainProfilePage({Key? key}) : super(key: key);

  @override
  State<MainProfilePage> createState() => _MainProfilePageState();
}

class _MainProfilePageState extends State<MainProfilePage> {
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  final SharedPreferenceModule preferenceModule =
      GetIt.instance.get<SharedPreferenceModule>();
  late UserItem? userItem;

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
      backgroundColor: AppResourses.appColors.whiteColor,
      body: _mainView(),
    );
  }

  Widget _mainView() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _profileView(),
          _addressView(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Settings",
              style: GoogleFonts.roboto(
                  fontSize: 20, color: AppResourses.appColors.darkColor),
            ),
          ),
          _profileItem("Deliveries", LineIcons.car, onTap: () {
            _gotoDeliveryPage();
          }),
          _profileItem("Invoices", LineIcons.fileInvoice, onTap: () {}),
          _profileItem("Payments", LineIcons.wallet, onTap: () {}),
          _profileItem("Invites", LineIcons.userFriends),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Referrals",
              style: GoogleFonts.roboto(
                  fontSize: 20, color: AppResourses.appColors.darkColor),
            ),
          ),
          _profileSubItem("Refer family & friends", "Earn 1 free delivery",
              LineIcons.userFriends),
          _profileSubItem("Invite your partner", "Earn 1 free delivery",
              LineIcons.userCheck),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Support",
              style: GoogleFonts.roboto(
                  fontSize: 20, color: AppResourses.appColors.darkColor),
            ),
          ),
          _profileItem("Help center", LineIcons.link),
          _profileItem("How Jaanor works", LineIcons.wiredNetwork),
          _profileItem("Give feedback", LineIcons.heart),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Legal",
              style: GoogleFonts.roboto(
                  fontSize: 20, color: AppResourses.appColors.darkColor),
            ),
          ),
          _profileItem("Terms of service", LineIcons.trademark),
          _profileItem("Privacy policy", LineIcons.userSecret),
          Container(
            padding: const EdgeInsets.all(16.0),
            width: double.infinity,
            child: TextButton(
                onPressed: _logoutAccount,
                child: Text(
                  "Log out",
                  style: GoogleFonts.roboto(
                      fontSize: 16, color: AppResourses.appColors.primaryColor),
                )),
          )
        ],
      ),
    );
  }

  //logout out of acccount
  void _logoutAccount() {
    AppPopupDialog(buildContext: context).presentDailog(
        "You may have to provide your email and password next time you return to login into JAANOR.",
        title: "Log out of JAANOR", onCompleted: () {
      preferenceModule.saveUserData("");
      userItemProvider.deleteAll().then((value) {
        AppNavigate(context).navigateAndDismissAll(const SplashPage(
          users: [],
        ));
      });
    });
  }

  Widget _profileSubItem(String title, String subTitle, IconData iconData,
      {Function? onTap}) {
    return Column(
      children: [
        ListTile(
          onTap: onTap != null ? onTap() : null,
          leading: Icon(
            iconData,
            color: Colors.black,
          ),
          title: Text(
            title,
            style: GoogleFonts.roboto(
                fontSize: 12, color: AppResourses.appColors.darkColor),
          ),
          subtitle: Text(
            subTitle,
            style: GoogleFonts.roboto(
                fontSize: 16, color: AppResourses.appColors.darkColor),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            color: Colors.black,
            size: 16,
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

  Widget _profileItem(String title, IconData iconData, {Function? onTap}) {
    return Column(
      children: [
        ListTile(
          onTap: () {
            onTap != null ? onTap() : null;
          },
          leading: Icon(
            iconData,
            color: Colors.black,
          ),
          title: Text(
            title,
            style: GoogleFonts.roboto(
                fontSize: 16, color: AppResourses.appColors.darkColor),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            color: Colors.black,
            size: 16,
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

  Widget _addressView() {
    return AppViews().borderredView(ListTile(
      onTap: () {},
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      title: Text.rich(
        TextSpan(
          text: 'Delivery Address:',
          style: GoogleFonts.roboto(fontSize: 14, color: Colors.grey),
          children: <TextSpan>[
            TextSpan(
                text: '19 Banana Street, East Legon',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: AppResourses.appColors.darkColor,
                )),
          ],
        ),
      ),
      subtitle: Text(
        "Tap to make edit",
        style: GoogleFonts.roboto(
            fontSize: 12, color: AppResourses.appColors.darkColor),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
      ),
    ));
  }

  void _gotoDeliveryPage() {
    AppNavigate(context).navigateWidgetPush(Container());
  }

  void _gotoProfilePage() {
    AppNavigate(context).navigateWidgetPush(Container());
  }

  Widget _profileView() {
    return AppViews().borderredView(ListTile(
      onTap: _gotoProfilePage,
      leading: ClipOval(
        child: Container(
          height: 50,
          width: 50,
          color: AppResourses.appColors.secondaryColor,
          child: Center(
            child: Text(
              userItem != null ? userItem!.fullName!.characters.first : "NA",
              style: GoogleFonts.roboto(
                  fontSize: 24, color: AppResourses.appColors.whiteColor),
            ),
          ),
        ),
      ),
      title: Text(userItem != null ? userItem!.fullName! : "N/A",
          style: GoogleFonts.roboto(
              fontSize: 16, color: AppResourses.appColors.darkColor)),
      subtitle: Text("Show Profile",
          style: GoogleFonts.roboto(
              fontSize: 14, color: AppResourses.appColors.grayColor)),
    ));
  }
}
