import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/order/order_call.dart';
import 'package:jaanor/api/product/product_call.dart';
import 'package:jaanor/common/app_enums.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/order_item.dart';
import 'package:jaanor/model/product_item.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/basket/order_util.dart';
import 'package:jaanor/ui/basket/track_order_page.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:jaanor/ui/common/location_picker_page.dart';
import 'package:jaanor/ui/payment/make_payment_page.dart';
import 'package:jaanor/ui/profile/all_orders_page.dart';
import 'package:line_icons/line_icons.dart';
import 'package:location_picker_flutter_map/location_picker_flutter_map.dart';
import 'package:simple_toast_message/simple_toast.dart';

class HomePage extends StatefulWidget {
  final Function(int pos) updatePosition;
  const HomePage({super.key, required this.updatePosition});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<OrderItem> upcomingItems = [];
  List<ProductItem> popularProducts = [];
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  late UserItem? userItem;
  bool isLoading = false;
  var orderCall = GetIt.instance.get<OrderCall>();
  var productCall = GetIt.instance.get<ProductCall>();
  int maxNoOfItems = 3;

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

  Future<void> _uiReady(BuildContext buildContext) async {
    _getUpcomings(AppResourses.appStrings.ordersUrl);
    _getPopularProducts(AppResourses.appStrings.productsUrl);
  }

  void _getPopularProducts(String url) {
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(url: url, data: {"search_text": ""});
    productCall.products(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      setState(() {
        popularProducts = result.list!;
      });
    }).onError((error, stackTrace) {});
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
    }).then((result) {
      setState(() {
        upcomingItems = result.list!;
      });
    }).onError((error, stackTrace) {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppResourses.appColors.whiteColor,
      body: _mainView(),
    );
  }

  void _cancelOrder(int pos) {
    OrderItem order = upcomingItems[pos];
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(
        url: AppResourses.appStrings.orderDeleteUrl,
        data: {"order_id": order.id});
    orderCall.cancel(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      setState(() {
        upcomingItems.removeAt(pos);
      });
      SimpleToast.showSuccessToast(
          context, "Jaanor", "Order cancelled successfully");
    }).onError((error, stackTrace) {});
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
          upcomingItems.length > maxNoOfItems
              ? _viewAllOrders()
              : Container(
                  height: 0.5,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  color: Colors.grey.withAlpha(100),
                ),
          userItem != null ? _inviteFriendsView() : Container(),
          _popularTitleView(),
          _popularItemsListView(),
        ],
      ),
    );
  }

  Widget _viewAllOrders() {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 0.5,
                margin: const EdgeInsets.only(left: 8),
                color: Colors.grey.withAlpha(100),
              ),
            ),
            GestureDetector(
              onTap: _proceedToAllOrders,
              child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    "View All",
                    style: GoogleFonts.montserrat(
                        color: AppResourses.appColors.primaryColor),
                  )),
            ),
            Expanded(
              child: Container(
                height: 0.5,
                margin: const EdgeInsets.only(right: 8),
                color: Colors.grey.withAlpha(100),
              ),
            ),
          ],
        ));
  }

  void _proceedToAllOrders() {
    AppNavigate(context).navigateWidgetPush(const AllOrderPage(
      upcomingOrder: true,
    ));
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
                    style: GoogleFonts.montserrat(
                        fontSize: 16, color: Colors.black),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 16),
                  child: Text(
                    userItem != null ? userItem!.fullName.toString() : "n/a",
                    style: GoogleFonts.montserrat(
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
                      style: GoogleFonts.montserrat(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),
                ),
              ),
            )
          ],
        ));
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
            style: GoogleFonts.montserrat(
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
              onPressed: () {
                widget.updatePosition(1);
              },
              child: Text(
                "+ Add New",
                style: GoogleFonts.montserrat(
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
            return OrderUtil.upcomingOrderItemView(upcomingItems[index],
                (OrderAction action) {
              if (action == OrderAction.selected) {
                _orderOptions(index);
              }
            });
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              height: 16,
              color: Colors.transparent,
            );
          },
          itemCount: upcomingItems.length > maxNoOfItems
              ? maxNoOfItems
              : upcomingItems.length,
        ));
  }

  void _orderOptions(int index) {
    OrderItem orderItem = upcomingItems[index];
    AppPopupDialog(buildContext: context).presentOrderOptionsView(
        context, orderItem, actionTaken: (OrderAction item) {
      if (item == OrderAction.cancel) {
        _promptToCancelOrder(index);
      } else if (item == OrderAction.share) {
        String message =
            "I use Jaanor to shop easily, use my code when onboarding: ${userItem?.inviteCode}";
        _inviteUser(message);
      } else if (item == OrderAction.updateAddress) {
        AppNavigate(context).navigateWidgetPush(LocationPickerPage(
          locationData: (data) {
            _updateDeliveryAddress(index, data);
          },
        ));
      } else if (item == OrderAction.payment) {
        if (orderItem.transactionId!.isNotEmpty &&
            orderItem.paymentLink!.isNotEmpty) {
          AppNavigate(context).navigateWidgetPush(MakePaymentPage(
            transactionId: orderItem.transactionId!,
            url: orderItem.paymentLink!,
          ));
        }
      } else if (item == OrderAction.track) {
        AppNavigate(context).navigateWidgetPush(TrackOrderPage(
          orderItem: orderItem,
        ));
      }
    });
  }

  void _updateDeliveryAddress(int pos, PickedData data) {
    setState(() {
      isLoading = true;
    });
    var authRequest =
        ApiRequest(url: AppResourses.appStrings.orderDeliveryAddressUrl, data: {
      "address": data.address,
      "latitude": data.latLong.latitude,
      "longitude": data.latLong.longitude,
      "order_id": upcomingItems[pos].id,
      "is_primary": false
    });
    orderCall.update(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      setState(() {
        upcomingItems[pos].deliveryAddress = data.address;
      });
      SimpleToast.showSuccessToast(
          context, "Jaanor", "Order updated successfully");
    }).onError((error, stackTrace) {});
  }

  void _promptToCancelOrder(int itemPosition) {
    AppPopupDialog(buildContext: context)
        .orderCancelPromptView((String reason) {
      _cancelOrder(itemPosition);
    });
  }

  void _inviteUser(String message) {
    AppPopupDialog(buildContext: context).startSharingContent(message);
  }

  Widget _inviteFriendsView() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Column(
        children: [
          ListTile(
            onTap: () {
              String message =
                  "I use JAANOR to manage all my recurring orders and purchases. Download here and use my invite code: ${userItem?.inviteCode}";
              _inviteUser(message);
            },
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
                "Referral Code: ${userItem?.inviteCode}",
                style: GoogleFonts.montserrat(
                    fontSize: 16,
                    color: AppResourses.appColors.darkColor,
                    fontWeight: FontWeight.bold),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: Text.rich(
                TextSpan(
                  text: 'Get a free delivery when you invite someone\n',
                  style:
                      GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
                  children: <TextSpan>[
                    TextSpan(
                        text: 'Tap to invite others',
                        style: GoogleFonts.montserrat(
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

  Widget _popularItemsListView() {
    return Container(
      margin: const EdgeInsets.only(top: 0, left: 12, right: 12),
      child: GridView.builder(
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 2.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, mainAxisExtent: 200),
        itemCount: popularProducts.length,
        itemBuilder: (context, index) {
          return OrderUtil.basicProductWidget(popularProducts[index],
              (ProductAction action) {
            widget.updatePosition(1);
          });
        },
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
            style: GoogleFonts.montserrat(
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
              onPressed: () {
                widget.updatePosition(1);
              },
              child: Text(
                "View All",
                style: GoogleFonts.montserrat(
                    fontSize: 14,
                    color: AppResourses.appColors.secondaryColor,
                    fontWeight: FontWeight.bold),
              ))
        ],
      ),
    );
  }
}
