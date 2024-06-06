import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_resources.dart';

class PasswordResetDonePage extends StatefulWidget {
  const PasswordResetDonePage({super.key});

  @override
  State<PasswordResetDonePage> createState() => _PasswordResetDonePageState();
}

class _PasswordResetDonePageState extends State<PasswordResetDonePage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  double value = 0.1;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..addListener(() => setState(() {
          value = _controller.value;
        }));
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {
    await _controller.forward();
    // ignore: use_build_context_synchronously
    Navigator.of(context)
      ..pop()
      ..pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppResourses.appColors.whiteColor,
      body: SizedBox(width: double.infinity, child: _mainView()),
    );
  }

  Widget _mainView() {
    return Column(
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
            "All Set Here!",
            style: GoogleFonts.montserrat(
                fontSize: 18, color: AppResourses.appColors.darkColor),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: Text(
            "You’ve successfully reset your account\nPassword and are good to go!\n\nYou can proceed to login now",
            textAlign: TextAlign.center,
            style: GoogleFonts.montserrat(
                fontSize: 14, color: AppResourses.appColors.darkColor),
          ),
        ),
      ],
    );
  }
}
