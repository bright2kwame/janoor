import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:jaanor/ui/main/home_tab_page.dart';
import 'package:jaanor/ui/payment/make_payment_page.dart';

class OrderCreatedPage extends StatefulWidget {
  final Map<String, dynamic> payload;
  final bool isOnboarding;
  const OrderCreatedPage(
      {super.key, required this.payload, required this.isOnboarding});

  @override
  State<OrderCreatedPage> createState() => _OrderCreatedPageState();
}

class _OrderCreatedPageState extends State<OrderCreatedPage> {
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
          title: "Order Placed",
          closingAction: () {
            Navigator.of(context).pop();
          }),
      backgroundColor: AppResourses.appColors.whiteColor,
      body: Column(
        children: [
          Expanded(child: _mainView()),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: PrimaryButton(
              text: "Make Payment",
              onClick: _proceedToPayment,
              size: Size((SizeConfig(context).screenW!) - 32, 50),
              color: AppResourses.appColors.primaryColor,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: GestureDetector(
                onTap: _proceedNow,
                child: Text.rich(
                  TextSpan(
                    text: "Not ready now? ",
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                          text: "Pay Later",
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
      ),
    );
  }

  void _proceedToPayment() {
    String paymentLink = widget.payload["payment_link"];
    String transactionId = widget.payload["transaction_id"];
    AppNavigate(context).navigateWidgetPush(
      MakePaymentPage(
        url: paymentLink,
        transactionId: transactionId,
      ),
      callback: (p0) {
        _proceedNow();
      },
    );
  }

  void _proceedNow() {
    if (widget.isOnboarding) {
      AppNavigate(context).navigateAndDismissAll(const HomeTabPage());
    } else {
      Navigator.of(context)
        ..pop(true)
        ..pop(true);
    }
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
          padding: const EdgeInsets.all(16),
          child: Text(
            "Order Placed Successfully",
            style: GoogleFonts.montserrat(
                fontSize: 18,
                color: AppResourses.appColors.primaryColor,
                fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text.rich(
            textAlign: TextAlign.center,
            TextSpan(
              text: 'Your order named',
              style: GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
              children: <TextSpan>[
                TextSpan(
                    text: ' ${widget.payload["basket_name"]} ',
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor,
                    )),
                TextSpan(
                    text:
                        'has been created successfully and scheduled to be processed every',
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      color: AppResourses.appColors.darkColor,
                    )),
                TextSpan(
                    text:
                        ' ${widget.payload["delivery_frequency_value"]} days ',
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      color: AppResourses.appColors.darkColor,
                    )),
                TextSpan(
                    text: 'to the address ',
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      color: AppResourses.appColors.darkColor,
                    )),
                TextSpan(
                    text: '${widget.payload["address"]}.',
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor,
                    )),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
