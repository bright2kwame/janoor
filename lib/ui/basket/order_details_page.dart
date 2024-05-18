import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/basket/order_payment_method_page.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:line_icons/line_icons.dart';

class OrderDetailsPage extends StatefulWidget {
  final String name;
  const OrderDetailsPage({super.key, required this.name});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  final TextEditingController _deliveryDateController = TextEditingController();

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
                text: "Proceed",
                onClick: _proceedToPayment,
                size: Size((SizeConfig(context).screenW!) - 32, 50),
                color: AppResourses.appColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _proceedToPayment() {
    AppNavigate(context).navigateWidgetPush(OrderPaymentMethodPage(
      name: widget.name,
    ));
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
              "${widget.name} Basket Information",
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
                text: 'Provide order information.\n',
                style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
                children: <TextSpan>[
                  TextSpan(
                      text:
                          'Help us give you a seamless experience on your Jaanor journey.',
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
              "What date in the month should we start delivering the items?",
              style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: TextFormField(
              controller: _deliveryDateController,
              readOnly: true,
              keyboardType: TextInputType.text,
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.pickerInputDecoration(
                  "Delivery Date", () {}),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 4, top: 32),
            child: Text(
              "How often should we deliver the items?",
              style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: TextFormField(
              controller: _deliveryDateController,
              readOnly: true,
              keyboardType: TextInputType.text,
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.pickerInputDecoration(
                  "Delivery Frequency", () {},
                  pickerIcon: LineIcons.arrowDown),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 4, top: 32),
            child: Text(
              "Tell us the delivery location. Be precise as you can. We don't want to miss you",
              style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: TextFormField(
              controller: _deliveryDateController,
              readOnly: true,
              keyboardType: TextInputType.text,
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.pickerInputDecoration(
                  "Delivery Address", () {},
                  pickerIcon: LineIcons.locationArrow),
            ),
          ),
        ],
      ),
    );
  }
}
