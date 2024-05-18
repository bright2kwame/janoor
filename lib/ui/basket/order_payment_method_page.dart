import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:jaanor/ui/main/home_tab_page.dart';

class OrderPaymentMethodPage extends StatefulWidget {
  final String name;
  const OrderPaymentMethodPage({super.key, required this.name});

  @override
  State<OrderPaymentMethodPage> createState() => _OrderPaymentMethodPageState();
}

class _OrderPaymentMethodPageState extends State<OrderPaymentMethodPage> {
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
          closingAction: () {
            Navigator.of(context).pop();
          }),
      backgroundColor: AppResourses.appColors.whiteColor,
      body: Column(
        children: [
          Expanded(child: _mainView()),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: PrimaryButton(
                text: "Save & Continue",
                onClick: _makePaymentNow,
                size: Size((SizeConfig(context).screenW!) - 32, 50),
                color: AppResourses.appColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _makePaymentNow() {
    AppNavigate(context).navigateAndDismissAll(const HomeTabPage());
  }

  Widget _mainView() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 16),
            child: Text(
              "Payment Information",
              style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text.rich(
              TextSpan(
                text: 'All your details are safe with us.\n',
                style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
                children: <TextSpan>[
                  TextSpan(
                      text: 'We will bill you a week to the delivery time.',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: AppResourses.appColors.grayColor,
                      )),
                ],
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 4, top: 32),
            child: Text(
              "Payment",
              style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(0),
                color: AppResourses.appColors.secondaryColor),
            child: Text(
              'A payment link will be sent to your email and phone to make payment a week to your order delivery date. This will include the cost of items as well as delivery cost. We will be sure to send you the invoice details.',
              style: GoogleFonts.roboto(fontSize: 14, color: Colors.white),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 4, top: 32),
            child: Text(
              "Shipping",
              style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(0),
                color: AppResourses.appColors.secondaryColor),
            child: Text(
              'We rely heavily on the shipping address you provided us when you were onboarding. Do not worry you can always make changes to that anytime.',
              style: GoogleFonts.roboto(fontSize: 14, color: Colors.white),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 4, top: 32),
            child: Text(
              "Billing Cycle",
              style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(0),
                color: AppResourses.appColors.secondaryColor),
            child: Text(
              'We rely heavily on the shipping address you provided us when you were onboarding. Do not worry you can always make changes to that anytime.',
              style: GoogleFonts.roboto(fontSize: 14, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
