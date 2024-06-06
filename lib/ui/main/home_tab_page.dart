import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/auth/auth_call.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/main/home_page.dart';
import 'package:jaanor/ui/mall/mall_list_page.dart';
import 'package:jaanor/ui/profile/main_profile_page.dart';
import 'package:jaanor/ui/profile/notification_page.dart';
import 'package:line_icons/line_icons.dart';

class HomeTabPage extends StatefulWidget {
  const HomeTabPage({super.key});

  @override
  State<HomeTabPage> createState() => _HomeTabPageState();
}

class _HomeTabPageState extends State<HomeTabPage> {
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  late UserItem? userItem;
  var authCall = GetIt.instance.get<AuthCall>();

  int _selectedTab = 0;

  List<Widget> _pages() {
    return [
      HomePage(
        updatePosition: (pos) {
          setState(() {
            _selectedTab = pos;
          });
        },
      ),
      const MallListPage(
        includeAppBar: false,
      ),
      const MainProfilePage(),
    ];
  }

  final List<String> _titles = const [
    "Jaanor",
    "Mall",
    "Profile",
  ];

  void _changeTab(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  @override
  void initState() {
    userItem = null;
    userItemProvider.list().then((value) {
      setState(() {
        userItem = value.first;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
    super.initState();
  }

  void _uiReady(BuildContext buildContext) {
    _getProfileUpdate();
  }

  void _getProfileUpdate() {
    var authRequest =
        ApiRequest(url: AppResourses.appStrings.userProfileUrl, data: {});
    authCall.getUser(authRequest).whenComplete(() {}).then((result) {
      _updateUser(result);
    }).onError((error, stackTrace) {});
  }

  void _updateUser(UserItem userItem) {
    userItemProvider.updatePartial(userItem.toMap());
  }

  List<Widget> buildMenuActions() {
    return [
      IconButton(
          onPressed: _startNotificationPage,
          icon: const Icon(
            LineIcons.bell,
            size: 18,
          ))
    ];
  }

  void _startNotificationPage() {
    AppNavigate(context).navigateWidgetPush(const NotificationPage());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar.mainBar(
            title: _titles[_selectedTab], actions: buildMenuActions()),
        backgroundColor: AppResourses.appColors.whiteColor,
        bottomNavigationBar: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppResourses.appColors.grayColor,
                  spreadRadius: 1,
                  blurRadius: 1,
                  offset: const Offset(1, 1),
                ),
              ],
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            ),
            child: BottomNavigationBar(
              backgroundColor: AppResourses.appColors.whiteColor,
              currentIndex: _selectedTab,
              type: BottomNavigationBarType.fixed,
              onTap: (index) => _changeTab(index),
              selectedItemColor: AppResourses.appColors.primaryColor,
              unselectedItemColor: AppResourses.appColors.tabIconColor,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              selectedLabelStyle: GoogleFonts.montserrat(
                  fontSize: 14, color: AppResourses.appColors.primaryColor),
              unselectedLabelStyle: GoogleFonts.montserrat(
                  fontSize: 14, color: AppResourses.appColors.darkColor),
              items: [
                BottomNavigationBarItem(
                    icon: const Icon(
                      LineIcons.home,
                      size: 24,
                    ),
                    activeIcon: Icon(
                      LineIcons.home,
                      size: 24,
                      color: AppResourses.appColors.primaryColor,
                    ),
                    label: "Home",
                    tooltip: "Home"),
                BottomNavigationBarItem(
                    icon: const Icon(
                      LineIcons.shoppingBasket,
                      size: 24,
                    ),
                    activeIcon: Icon(
                      LineIcons.shoppingBasket,
                      size: 24,
                      color: AppResourses.appColors.primaryColor,
                    ),
                    tooltip: "Mall",
                    label: "Mall"),
                BottomNavigationBarItem(
                    icon: const Icon(
                      LineIcons.userAlt,
                      size: 24,
                    ),
                    activeIcon: Icon(
                      LineIcons.userAlt,
                      size: 24,
                      color: AppResourses.appColors.primaryColor,
                    ),
                    tooltip: "Profile",
                    label: "Profile"),
              ],
            )),
        body: _pages()[_selectedTab]);
  }
}
