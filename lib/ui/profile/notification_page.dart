import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:jaanor/api/auth/auth_call.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/notification_item.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({Key? key}) : super(key: key);

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final AuthCall authCall = GetIt.instance.get<AuthCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  late UserItem? userItem;
  bool isLoading = false;
  List<NotificationItem> items = [];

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
    _getNotificationData(AppResourses.appStrings.userLoginUrl);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.subBar(
        leadingAction: () {
          Navigator.of(context).pop();
        },
        title: "Notification",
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
      ],
    ));
  }

  void _getNotificationData(String url) {
    var request = ApiRequest(url: url, data: {});
    setState(() {
      isLoading = true;
    });
    authCall.notifications(request).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((value) {
      setState(() {
        items = value.list ?? [];
      });
    }).onError((error, stackTrace) {});
  }
}
