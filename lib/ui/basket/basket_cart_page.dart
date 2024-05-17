import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/basket/order_preview_page.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';

class BasketCartPage extends StatefulWidget {
  final String name;
  const BasketCartPage({super.key, required this.name});

  @override
  State<BasketCartPage> createState() => _BasketCartPageState();
}

class _BasketCartPageState extends State<BasketCartPage> {
  final TextEditingController _searchController = TextEditingController();

  List<String> categories = [
    "All",
    "Water",
    "Flakes",
    "Meat",
    "Fruits",
    "Meat",
    "Fruits"
  ];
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
                text: "Preview Order",
                onClick: _savePhoneNumber,
                size: Size((SizeConfig(context).screenW!) - 32, 50),
                color: AppResourses.appColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _savePhoneNumber() {
    AppNavigate(context).navigateWidgetPush(OrderPreviewPage(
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
                text: 'Add items to your basket and we get it delivered.\n',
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
          Padding(
            padding:
                const EdgeInsets.only(top: 16, bottom: 8, left: 16, right: 16),
            child: TextFormField(
              controller: _searchController,
              keyboardType: TextInputType.text,
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.searchInputDecoration(
                  "Search Name", () {},
                  trailingIcon: Icons.done),
            ),
          ),
          _categoryListView(),
          _itemListView()
        ],
      ),
    );
  }

  Widget _categoryListView() {
    return Container(
        height: 40,
        color: Colors.white,
        margin: const EdgeInsets.only(top: 8, left: 16, right: 16),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          primary: false,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: currentCategory == index
                      ? AppResourses.appColors.secondaryColor
                      : AppResourses.appColors.secondaryColor.withAlpha(100),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  )),
              onPressed: () {
                setState(() {
                  currentCategory = index;
                });
              },
              child: Text(
                categories[index],
                style: GoogleFonts.roboto(
                    color: currentCategory == index
                        ? AppResourses.appColors.whiteColor
                        : Colors.black),
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(
              width: 2,
            );
          },
          itemCount: categories.length,
        ));
  }

  Widget _itemListView() {
    return Container(
      margin: const EdgeInsets.only(top: 8, left: 12, right: 12),
      child: GridView.builder(
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 2.0),
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return _basketItemWidget();
        },
      ),
    );
  }

  Widget _basketItemWidget() {
    return Container(
      margin: const EdgeInsets.all(2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Image.network(
              "https://cdn.thewirecutter.com/wp-content/media/2020/10/waterbottles-2048px-01162-2x1-1.jpg",
              fit: BoxFit.cover,
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                elevation: 0,
                backgroundColor: AppResourses.appColors.grayColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(0),
                )),
            onPressed: () {},
            child: Text(
              " + Add to Basket",
              style:
                  GoogleFonts.roboto(color: AppResourses.appColors.whiteColor),
            ),
          )
        ],
      ),
    );
  }
}
