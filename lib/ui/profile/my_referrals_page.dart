import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/auth/auth_call.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';

class MyReferralsPage extends StatefulWidget {
  const MyReferralsPage({Key? key}) : super(key: key);

  @override
  State<MyReferralsPage> createState() => _MyReferralsPageState();
}

class _MyReferralsPageState extends State<MyReferralsPage> {
  final AuthCall authCall = GetIt.instance.get<AuthCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  late UserItem? userItem;
  List<UserItem> referrals = [];
  bool isLoading = false;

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
    _getReferralsData(AppResourses.appStrings.userReferralUrl);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.subBar(
        leadingAction: () {
          Navigator.of(context).pop();
        },
        title: "My Referrals",
      ),
      body: _parentView(),
    );
  }

  Widget _parentView() {
    return SingleChildScrollView(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppProgressIndicator().inderminateProgress(isLoading),
        _invitesView()
      ],
    ));
  }

  Widget _invitesView() {
    return Container(
        margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        child: ListView.separated(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            UserItem userItem = referrals[index];
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.withAlpha(40))),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: ClipOval(
                  child: Container(
                    width: 50,
                    height: 50,
                    color: AppResourses.appColors.secondaryColor,
                    child: Center(
                      child: Text(userItem.fullName.toString().characters.first,
                          style: GoogleFonts.montserrat(
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
                title: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    userItem.fullName ?? "",
                    style: GoogleFonts.montserrat(
                        color: AppResourses.appColors.darkColor, fontSize: 16),
                  ),
                ),
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              height: 16,
              color: Colors.transparent,
            );
          },
          itemCount: referrals.length,
        ));
  }

  void _getReferralsData(String url) {
    var request = ApiRequest(url: url, data: {});
    setState(() {
      isLoading = true;
    });
    authCall.myReferrals(request).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((value) {
      setState(() {
        referrals.addAll(value.list ?? []);
      });
    }).onError((error, stackTrace) {});
  }
}
