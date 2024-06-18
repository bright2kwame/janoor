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
import 'package:jaanor/ui/payment/transactions_page.dart';
import 'package:jaanor/ui/profile/account_profile_page.dart';
import 'package:jaanor/ui/profile/all_orders_page.dart';
import 'package:jaanor/ui/invoice/invoices_page.dart';
import 'package:jaanor/ui/profile/my_referrals_page.dart';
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Settings",
              style: GoogleFonts.montserrat(
                  fontSize: 20, color: AppResourses.appColors.darkColor),
            ),
          ),
          _profileItem("Deliveries", LineIcons.car, onTap: () {
            _gotoDeliveryPage();
          }),
          _profileItem("Invoices", LineIcons.fileInvoice, onTap: () {
            _gotoInvoicesPage();
          }),
          _profileItem("Transactions", LineIcons.wallet, onTap: () {
            _gotoTransactionsPage();
          }),
          _profileItem("Invites", LineIcons.userFriends, onTap: () {
            _gotoReferralsPage();
          }),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Referrals",
              style: GoogleFonts.montserrat(
                  fontSize: 20, color: AppResourses.appColors.darkColor),
            ),
          ),
          _profileSubItem(
              "Refer family & friends", "Earn 1 free delivery", LineIcons.award,
              onTap: () {
            _inviteUser();
          }),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Support",
              style: GoogleFonts.montserrat(
                  fontSize: 20, color: AppResourses.appColors.darkColor),
            ),
          ),
          _profileItem("Help center", LineIcons.link, onTap: () {
            _openUrl("https://wa.me/233241644144?text=");
          }),
          _profileItem("How Jaanor works", LineIcons.wiredNetwork, onTap: () {
            _openUrl(AppResourses.appStrings.howItWorksUrl);
          }),
          _profileItem("Give feedback", LineIcons.heart, onTap: () {
            _openUrl("https://wa.me/233241644144?text=");
          }),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Legal",
              style: GoogleFonts.montserrat(
                  fontSize: 20, color: AppResourses.appColors.darkColor),
            ),
          ),
          _profileItem("Terms of service", LineIcons.trademark, onTap: () {
            _openUrl(AppResourses.appStrings.termsUrl);
          }),
          _profileItem("Privacy policy", LineIcons.userSecret, onTap: () {
            _openUrl(AppResourses.appStrings.privacyUrl);
          }),
          Container(
            padding: const EdgeInsets.all(16.0),
            width: double.infinity,
            child: TextButton(
                onPressed: _logoutAccount,
                child: Text(
                  "Log out",
                  style: GoogleFonts.montserrat(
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
          onTap: onTap != null
              ? () {
                  onTap();
                }
              : null,
          leading: Icon(
            iconData,
            color: Colors.black,
          ),
          title: Text(
            title,
            style: GoogleFonts.montserrat(
                fontSize: 12,
                color: AppResourses.appColors.darkColor.withAlpha(100)),
          ),
          subtitle: Text(
            subTitle,
            style: GoogleFonts.montserrat(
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
            style: GoogleFonts.montserrat(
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

  void _gotoDeliveryPage() {
    AppNavigate(context).navigateWidgetPush(const AllOrderPage(
      upcomingOrder: false,
    ));
  }

  void _gotoReferralsPage() {
    AppNavigate(context).navigateWidgetPush(const MyReferralsPage());
  }

  void _gotoInvoicesPage() {
    AppNavigate(context).navigateWidgetPush(const InvoicesPage());
  }

  void _gotoTransactionsPage() {
    AppNavigate(context).navigateWidgetPush(const TransactionsPage());
  }

  void _gotoProfilePage() {
    AppNavigate(context).navigateWidgetPush(const AccountProfilePage());
  }

  void _openUrl(String urlString) {
    Uri url = Uri.parse(urlString);
    AppPopupDialog(buildContext: context).startlaunchUrl(url);
  }

  void _inviteUser() {
    String code = userItem?.inviteCode ?? "";
    AppPopupDialog(buildContext: context).startSharingContent(
        "I use JAANOR to manage all my recurring orders and purchases. Download here and use my invite code: $code");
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
              style: GoogleFonts.montserrat(
                  fontSize: 24, color: AppResourses.appColors.whiteColor),
            ),
          ),
        ),
      ),
      title: Text(userItem != null ? userItem!.fullName! : "N/A",
          style: GoogleFonts.montserrat(
              fontSize: 16, color: AppResourses.appColors.darkColor)),
      subtitle: Text("Show Profile",
          style: GoogleFonts.montserrat(
              fontSize: 14, color: AppResourses.appColors.grayColor)),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.black,
        size: 16,
      ),
    ));
  }
}
