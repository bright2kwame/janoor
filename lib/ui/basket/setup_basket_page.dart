import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/basket/basket_cart_page.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';

class SetupBasketPage extends StatefulWidget {
  const SetupBasketPage({super.key});

  @override
  State<SetupBasketPage> createState() => _SetupBasketPageState();
}

class _SetupBasketPageState extends State<SetupBasketPage> {
  final TextEditingController _basketNameController = TextEditingController();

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
          title: "Setup Basket",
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
                onClick: _addBasketItem,
                size: Size((SizeConfig(context).screenW!) - 32, 50),
                color: AppResourses.appColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _addBasketItem() {
    String basketName = _basketNameController.text.trim();
    if (basketName.isEmpty) {
      return;
    }
    AppNavigate(context).navigateWidgetPush(BasketCartPage(name: basketName));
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
              "Shopping Basket Name",
              style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 32),
            child: Text.rich(
              TextSpan(
                text:
                    'Create a basket that you can put your items in for delivery at your door step. ',
                style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
                children: <TextSpan>[
                  TextSpan(
                      text:
                          'The name should be something you can easily identify. You can have more than one basket.',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: AppResourses.appColors.grayColor,
                      )),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: TextFormField(
              controller: _basketNameController,
              keyboardType: TextInputType.text,
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.outlinedDecoration("Basket Name"),
            ),
          ),
        ],
      ),
    );
  }
}
