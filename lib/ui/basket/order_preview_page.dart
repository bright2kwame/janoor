import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/basket/order_details_page.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:line_icons/line_icons.dart';

class OrderPreviewPage extends StatefulWidget {
  final String name;
  const OrderPreviewPage({super.key, required this.name});

  @override
  State<OrderPreviewPage> createState() => _OrderPreviewPageState();
}

class _OrderPreviewPageState extends State<OrderPreviewPage> {
  List<String> items = [
    "All",
    "Water",
    "Flakes",
    "Meat",
    "Water",
    "Flakes",
    "Meat"
  ];

  int currentCategory = 0;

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
                onClick: _proceedToDetails,
                size: Size((SizeConfig(context).screenW!) - 32, 50),
                color: AppResourses.appColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _proceedToDetails() {
    AppNavigate(context).navigateWidgetPush(OrderDetailsPage(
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
              "${widget.name} Basket",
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
                text: 'Items added to basket. Make change you would love to.\n',
                style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
                children: <TextSpan>[
                  TextSpan(
                      text: 'We will keep you updated every step of the way.',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: AppResourses.appColors.grayColor,
                      )),
                ],
              ),
            ),
          ),
          _itemListView()
        ],
      ),
    );
  }

  Widget _itemListView() {
    return Container(
      margin: const EdgeInsets.only(top: 8, left: 16, right: 16),
      child: ListView.separated(
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 2.0),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return _basketItemWidget();
        },
        separatorBuilder: (context, index) {
          return const Divider(
            height: 5,
            color: Colors.transparent,
          );
        },
      ),
    );
  }

  Widget _basketItemWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.network(
          "https://cdn.thewirecutter.com/wp-content/media/2020/10/waterbottles-2048px-01162-2x1-1.jpg",
          fit: BoxFit.cover,
          width: 120,
          height: 120,
        ),
        Expanded(
            child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(2),
                child: Text(
                  "30Ml Milo",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                      fontSize: 18, color: AppResourses.appColors.darkColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(2),
                child: Text(
                  "Unilever Ghana",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                      fontSize: 16, color: AppResourses.appColors.grayColor),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: const BorderRadius.all(Radius.zero)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.zero))),
                        onPressed: () {},
                        label: Icon(
                          LineIcons.plus,
                          size: 16,
                          color: AppResourses.appColors.secondaryColor,
                        )),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "2",
                        style: GoogleFonts.roboto(
                            fontSize: 16,
                            color: AppResourses.appColors.darkColor),
                      ),
                    ),
                    ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.zero))),
                        onPressed: () {},
                        label: Icon(
                          LineIcons.minus,
                          size: 16,
                          color: AppResourses.appColors.secondaryColor,
                        ))
                  ],
                ),
              )
            ],
          ),
        )),
        Padding(
          padding: const EdgeInsets.all(2),
          child: Text(
            "GHS 12.00",
            style: GoogleFonts.roboto(
                fontSize: 16, color: AppResourses.appColors.secondaryColor),
          ),
        )
      ],
    );
  }
}
