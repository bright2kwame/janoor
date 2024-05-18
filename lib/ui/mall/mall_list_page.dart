import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';

class MallListPage extends StatefulWidget {
  const MallListPage({super.key});

  @override
  State<MallListPage> createState() => _MallListPageState();
}

class _MallListPageState extends State<MallListPage> {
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
      backgroundColor: AppResourses.appColors.whiteColor,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: ElevatedButton(
        style: ElevatedButton.styleFrom(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.zero)),
            backgroundColor: AppResourses.appColors.secondaryColor),
        child: Text(
          "Save Basket",
          style: GoogleFonts.roboto(color: AppResourses.appColors.whiteColor),
        ),
        onPressed: () {},
      ),
      body: _mainView(),
    );
  }

  Widget _mainView() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
