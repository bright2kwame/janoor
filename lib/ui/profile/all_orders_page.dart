import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:jaanor/api/order/order_call.dart';
import 'package:jaanor/common/app_enums.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/order_history_item.dart';
import 'package:jaanor/model/order_item.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/basket/order_util.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';

class AllOrderPage extends StatefulWidget {
  final bool upcomingOrder;
  const AllOrderPage({Key? key, required this.upcomingOrder}) : super(key: key);

  @override
  State<AllOrderPage> createState() => _AllOrderPageState();
}

class _AllOrderPageState extends State<AllOrderPage> {
  final OrderCall orderCall = GetIt.instance.get<OrderCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  late UserItem? userItem;
  bool isLoading = false;
  List<OrderHistoryItem> historyItems = [];
  List<OrderItem> upcomingItems = [];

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
    if (widget.upcomingOrder) {
      _getUpcomings(AppResourses.appStrings.ordersUrl);
    } else {
      _allOrders(AppResourses.appStrings.orderHistoryUrl, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.subBar(
        leadingAction: () {
          Navigator.of(context).pop();
        },
        title: widget.upcomingOrder ? "Upcoming Deliveries" : "Previous Orders",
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
        _ordersView()
      ],
    ));
  }

  Widget _ordersView() {
    return Container(
        margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        child: ListView.separated(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            return widget.upcomingOrder
                ? OrderUtil.upcomingOrderItemView(
                    upcomingItems[index], (OrderAction action) {})
                : OrderUtil.orderHistoryItemView(
                    historyItems[index], (OrderAction action) {});
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              height: 16,
              color: Colors.transparent,
            );
          },
          itemCount:
              widget.upcomingOrder ? upcomingItems.length : historyItems.length,
        ));
  }

  void _getUpcomings(String url) {
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(url: url, data: {"search_text": ""});
    orderCall.upcomings(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((value) {
      setState(() {
        upcomingItems.addAll(value.list ?? []);
      });
    }).onError((error, stackTrace) {});
  }

  void _allOrders(String url, bool isMore) {
    var request = ApiRequest(url: url, data: {});
    setState(() {
      isLoading = true;
    });
    orderCall.history(request).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((value) {
      setState(() {
        historyItems.addAll(value.list ?? []);
      });
    }).onError((error, stackTrace) {});
  }
}
