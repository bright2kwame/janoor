import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:line_icons/line_icons.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> items = ["Try", "Two"];
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  late UserItem? userItem;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    userItem = null;
    userItemProvider.list().then((value) {
      setState(() {
        userItem = value.first;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppResourses.appColors.whiteColor,
      body: _mainView(),
    );
  }

  Widget _mainView() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppProgressIndicator().inderminateProgress(isLoading,
              color: AppResourses.appColors.secondaryColor),
          _welcomeView(),
          _basketTitleView(),
          _basketsView(),
          _deliveryAddressView(),
          _inviteFriendsView(),
          _invoiceTitleView(),
          _invoiceView(),
          _popularTitleView(),
          _popularItemsListView(),
        ],
      ),
    );
  }

  Widget _welcomeView() {
    return Container(
        padding: const EdgeInsets.all(8.0),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration:
            BoxDecoration(border: Border.all(color: Colors.grey.withAlpha(50))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 16),
                  child: Text(
                    "Good ${_greetUser()},",
                    style:
                        GoogleFonts.roboto(fontSize: 16, color: Colors.black),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 16),
                  child: Text(
                    userItem != null ? userItem!.fullName.toString() : "n/a",
                    style: GoogleFonts.roboto(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            ClipOval(
              child: Container(
                width: 50,
                height: 50,
                color: AppResourses.appColors.secondaryColor,
                child: Center(
                  child: Text(
                      userItem != null
                          ? userItem!.fullName.toString().characters.first
                          : "n/a",
                      style: GoogleFonts.roboto(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),
                ),
              ),
            )
          ],
        ));
  }

  Widget _invoiceTitleView() {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Recent Invoices",
            style: GoogleFonts.roboto(
                fontSize: 16,
                color: AppResourses.appColors.darkColor,
                fontWeight: FontWeight.normal),
          ),
          Expanded(
            child: Container(
              height: 0.5,
              margin: const EdgeInsets.only(left: 8),
              color: Colors.grey.withAlpha(100),
            ),
          )
        ],
      ),
    );
  }

  Widget _basketTitleView() {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Upcoming Deliveries",
            style: GoogleFonts.roboto(
                fontSize: 16,
                color: AppResourses.appColors.darkColor,
                fontWeight: FontWeight.normal),
          ),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size(100, 30),
                  elevation: 0.1,
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero)),
              onPressed: () {},
              child: Text(
                "+ Add New",
                style: GoogleFonts.roboto(
                    fontSize: 14,
                    color: AppResourses.appColors.secondaryColor,
                    fontWeight: FontWeight.bold),
              ))
        ],
      ),
    );
  }

  Widget _basketsView() {
    return Container(
        margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        child: ListView.separated(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            return _basketItemView();
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              height: 16,
              color: Colors.transparent,
            );
          },
          itemCount: items.length,
        ));
  }

  Widget _deliveryAddressView() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Column(
        children: [
          Container(
            height: 0.5,
            margin: const EdgeInsets.only(left: 8),
            color: Colors.grey.withAlpha(100),
          ),
          ListTile(
            onTap: () {},
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
            leading: ClipOval(
              child: Container(
                height: 32,
                width: 32,
                color: AppResourses.appColors.secondaryColor,
                child: const Icon(
                  LineIcons.addressBookAlt,
                  size: 24,
                  color: Colors.white,
                ),
              ),
            ),
            title: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: Text(
                "Delivery Address",
                style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: AppResourses.appColors.darkColor,
                    fontWeight: FontWeight.bold),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: Text.rich(
                TextSpan(
                  text: '19 Banana Street East Legon \n',
                  style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
                  children: <TextSpan>[
                    TextSpan(
                        text: 'Tap to edit',
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          color: AppResourses.appColors.grayColor,
                        )),
                  ],
                ),
              ),
            ),
            trailing: Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppResourses.appColors.grayColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _inviteFriendsView() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Column(
        children: [
          Container(
            height: 0.5,
            margin: const EdgeInsets.only(left: 8),
            color: Colors.grey.withAlpha(100),
          ),
          ListTile(
            onTap: () {},
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
            leading: ClipOval(
              child: Container(
                height: 32,
                width: 32,
                color: AppResourses.appColors.primaryColor,
                child: const Icon(
                  LineIcons.userFriends,
                  size: 24,
                  color: Colors.white,
                ),
              ),
            ),
            title: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: Text(
                "Invite Partner or Friends",
                style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: AppResourses.appColors.darkColor,
                    fontWeight: FontWeight.bold),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: Text.rich(
                TextSpan(
                  text: 'Get 1 free delivery when you invite someone \n',
                  style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
                  children: <TextSpan>[
                    TextSpan(
                        text: 'Start here',
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          color: AppResourses.appColors.grayColor,
                        )),
                  ],
                ),
              ),
            ),
            trailing: Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppResourses.appColors.grayColor,
            ),
          ),
        ],
      ),
    );
  }

  String _greetUser() {
    final currentTime = DateTime.now();
    final hour = currentTime.hour;
    if (hour < 12) {
      return 'morning';
    } else if (hour < 18) {
      return 'afternoon';
    } else {
      return 'evening';
    }
  }

  Widget _basketItemView() {
    return ListTile(
      onTap: () {},
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      leading: Image.network(
        "https://cdn.thewirecutter.com/wp-content/media/2020/10/waterbottles-2048px-01162-2x1-1.jpg",
        fit: BoxFit.cover,
        width: 80,
        height: 80,
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Text(
          "Dad's Basket",
          style: GoogleFonts.roboto(
              fontSize: 16,
              color: AppResourses.appColors.darkColor,
              fontWeight: FontWeight.bold),
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Text.rich(
          TextSpan(
            text: 'Next Delivery Date: ',
            style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
            children: <TextSpan>[
              TextSpan(
                  text: '12th May, 2024',
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    color: AppResourses.appColors.grayColor,
                  )),
            ],
          ),
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: AppResourses.appColors.grayColor,
      ),
    );
  }

  Widget _invoiceView() {
    return Container(
        margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        child: ListView.separated(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            return _invoiceItemView();
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              height: 16,
              color: Colors.transparent,
            );
          },
          itemCount: items.length,
        ));
  }

  Widget _invoiceItemView() {
    return ListTile(
      onTap: () {},
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 50,
          width: 50,
          color: AppResourses.appColors.secondaryColor,
          child: Center(
            child: Image.asset(
              AppResourses.appImages.iconBill,
              width: 32,
              height: 32,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Text.rich(
          TextSpan(
            text: 'GHS ',
            style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
            children: <TextSpan>[
              TextSpan(
                text: '1,050',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: AppResourses.appColors.grayColor,
                ),
              ),
              TextSpan(
                text: '.00',
                style: GoogleFonts.roboto(
                  fontSize: 12,
                  color: AppResourses.appColors.grayColor,
                ),
              ),
            ],
          ),
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Text.rich(
          TextSpan(
            text: 'Date: ',
            style: GoogleFonts.roboto(fontSize: 14, color: Colors.black),
            children: <TextSpan>[
              TextSpan(
                  text: '12th May, 2024',
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    color: AppResourses.appColors.grayColor,
                  )),
            ],
          ),
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: AppResourses.appColors.grayColor,
      ),
    );
  }

  Widget _popularItemsListView() {
    return Container(
      margin: const EdgeInsets.only(top: 0, left: 12, right: 12),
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

  Widget _popularTitleView() {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Popular Purchases",
            style: GoogleFonts.roboto(
                fontSize: 16,
                color: AppResourses.appColors.darkColor,
                fontWeight: FontWeight.normal),
          ),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size(100, 30),
                  elevation: 0.1,
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero)),
              onPressed: () {},
              child: Text(
                "View All",
                style: GoogleFonts.roboto(
                    fontSize: 14,
                    color: AppResourses.appColors.secondaryColor,
                    fontWeight: FontWeight.bold),
              ))
        ],
      ),
    );
  }
}
