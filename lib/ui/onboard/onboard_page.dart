import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/pager_item_entity.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:jaanor/ui/onboard/login_page.dart';
import 'package:jaanor/ui/onboard/profile_details_page.dart';

class OnboardPage extends StatefulWidget {
  const OnboardPage({Key? key}) : super(key: key);

  @override
  State<OnboardPage> createState() => _OnboardPageState();
}

class _OnboardPageState extends State<OnboardPage> {
  int _currentPage = 0;
  late PageController _controller;
  List<PagerItemEntity> contents = [
    PagerItemEntity(
        title: "Modern Shopping",
        message: "Re-defining how shoping is done in Africa",
        image: AppResourses.appImages.onboardCustomers),
    PagerItemEntity(
        title: "Recurring Shopping",
        message: "Re-defining how shoping is done in Africa",
        image: AppResourses.appImages.onboardCustomers),
    PagerItemEntity(
        title: "Seamless Experience",
        message: "Re-defining how shoping is done in Africa",
        image: AppResourses.appImages.onboardCustomers)
  ];

  @override
  void initState() {
    _controller = PageController();
    super.initState();
  }

  AnimatedContainer _buildDots({
    int? index,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(50),
        ),
        color: _currentPage == index
            ? AppResourses.appColors.primaryColor
            : AppResourses.appColors.grayColor,
      ),
      margin: const EdgeInsets.only(right: 5),
      height: 10,
      curve: Curves.easeIn,
      width: _currentPage == index ? 20 : 10,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
            child: Container(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                  child: PageView.builder(
                      physics: const BouncingScrollPhysics(),
                      controller: _controller,
                      onPageChanged: (value) =>
                          setState(() => _currentPage = value),
                      itemCount: contents.length,
                      itemBuilder: (context, i) {
                        return Padding(
                            padding: const EdgeInsets.all(32.0),
                            child:
                                SvgPicture.asset(contents[_currentPage].image));
                      })),
              const SizedBox(height: 16),
              Text(
                contents[_currentPage].title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.montserrat(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Text(
                contents[_currentPage].message,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
                textAlign: TextAlign.center,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    contents.length,
                    (int index) => _buildDots(
                      index: index,
                    ),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16),
                width: double.infinity,
                child: PrimaryButton(
                  text: "Get Started",
                  onClick: _proceedToSignUp,
                  size: Size((SizeConfig(context).screenW!) - 32, 50),
                  color: AppResourses.appColors.primaryColor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 16),
                child: GestureDetector(
                  onTap: () {
                    _proceedToSignIn();
                  },
                  child: Text.rich(
                    TextSpan(
                      text: 'Already have account? ',
                      style:
                          GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
                      children: <TextSpan>[
                        TextSpan(
                            text: 'Sign In',
                            style: GoogleFonts.montserrat(
                                fontSize: 14,
                                color: AppResourses.appColors.primaryColor,
                                decoration: TextDecoration.underline)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        )));
  }

  void _proceedToSignUp() {
    AppNavigate(context).navigateWidgetPush(const ProfileDetailsPage());
  }

  void _proceedToSignIn() {
    AppNavigate(context).navigateWidgetPush(const LoginPage());
  }
}
