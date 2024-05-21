import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/ui/main/home_tab_page.dart';
import 'package:jaanor/ui/onboard/email_verification_page.dart';
import 'package:jaanor/ui/onboard/onboard_page.dart';

class SplashPage extends StatefulWidget {
  final List<UserItem> users;
  const SplashPage({super.key, required this.users});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppResourses.appColors.primaryColor,
      body: Center(
        child: SizedBox(
          height: 150,
          width: 150,
          child: SvgPicture.asset(
            AppResourses.appImages.whiteIcon,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }

  void _uiReady(BuildContext buildContext) {
    Future.delayed(const Duration(milliseconds: 5000), () {
      AppNavigate(context).navigateWithPushAll(_chooseStartUpScreen());
    });
  }

  Widget _chooseStartUpScreen() {
    if (widget.users.isEmpty) {
      return const OnboardPage();
    } else if (!widget.users.first.isActive!) {
      return EmailVerificationPage(
        emailAddress: widget.users.first.email ?? "",
      );
    } else {
      return const HomeTabPage();
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }
}
