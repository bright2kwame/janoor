import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/order/order_call.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/order_charge_item.dart';
import 'package:jaanor/model/selected_order_item.dart';
import 'package:jaanor/ui/basket/setup_basket_page.dart';
import 'package:jaanor/ui/common/app_progress_indicator.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:line_icons/line_icons.dart';

class OrderPreviewPage extends StatefulWidget {
  final List<SelectedOrderItem> items;
  final bool isOnboarding;
  const OrderPreviewPage(
      {super.key, required this.items, required this.isOnboarding});

  @override
  State<OrderPreviewPage> createState() => _OrderPreviewPageState();
}

class _OrderPreviewPageState extends State<OrderPreviewPage> {
  List<SelectedOrderItem> items = [];
  var orderCall = GetIt.instance.get<OrderCall>();
  List<OrderChargeItem> charges = [];
  bool isLoading = false;
  double total = 0.00;
  double subTotal = 0.00;
  double totalServiceChargeTotal = 0.00;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {
    setState(() {
      items = widget.items;
    });
    _calculateCharges();
    _getCharges(AppResourses.appStrings.orderChargesUrl);
  }

  void _getCharges(String url) {
    setState(() {
      isLoading = true;
    });
    var authRequest = ApiRequest(url: url, data: {});
    orderCall.charges(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      setState(() {
        charges = result.list!;
      });
      _calculateCharges();
    }).onError((error, stackTrace) {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.onBoardBar(
          backgroundColor: Colors.white,
          title: "Order Preview",
          closingAction: () {
            Navigator.of(context).pop();
          }),
      backgroundColor: AppResourses.appColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _mainView()),
            _priceTotalView(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: PrimaryButton(
                text: "Checkout",
                isEnabled: !isLoading,
                onClick: _proceedToDetails,
                size: Size((SizeConfig(context).screenW!) - 16, 50),
                color: AppResourses.appColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _calculateCharges() {
    subTotal = items
        .map((item) =>
            (item.quantity * double.parse(item.variant.pricePerItem ?? "0.00")))
        .reduce((value, element) => value + element);

    totalServiceChargeTotal = 0.00;
    if (charges.isNotEmpty) {
      totalServiceChargeTotal = charges
          .map((item) => double.parse(item.amount ?? "0.00"))
          .reduce((value, element) => value + element);
    }
    total = totalServiceChargeTotal + subTotal;
    setState(() {});
  }

  void _proceedToDetails() {
    if (charges.isEmpty) {
      return;
    }
    final Map<String, dynamic> orderPayload = {
      "sub_total": subTotal,
      "delivery_amount": totalServiceChargeTotal,
      "total_amount": total,
      "order_items": items
          .toString()
          .replaceAll("[", "")
          .replaceAll("]", "")
          .replaceAll(" ", "")
    };
    AppNavigate(context).navigateWidgetPush(
      SetupBasketPage(
        payload: orderPayload,
        isOnboarding: widget.isOnboarding,
      ),
      callback: (done) {
        if (done) {
          Navigator.of(context).pop(true);
        }
      },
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
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 0, top: 8),
            child: Text(
              "Selected Items",
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text.rich(
              TextSpan(
                text: 'Review the order once again.\n',
                style:
                    GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
                children: <TextSpan>[
                  TextSpan(
                      text:
                          'Your order is very important to us and we want to be sure you haven\'t missed anything.',
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        color: AppResourses.appColors.grayColor,
                      )),
                ],
              ),
            ),
          ),
          _itemListView(),
        ],
      ),
    );
  }

  Widget _priceTotalView() {
    List<Widget> wList = List.generate(charges.length, (index) {
      OrderChargeItem chargeItem = charges[index];
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '${chargeItem.name}\n',
            style: GoogleFonts.montserrat(
                fontSize: 16, color: AppResourses.appColors.grayColor),
          ),
          Text(
            '${chargeItem.currency} ${chargeItem.amount}\n',
            style: GoogleFonts.montserrat(
                fontSize: 16, color: AppResourses.appColors.darkColor),
          ),
        ],
      );
    });
    return Column(
      children: [
        Container(
          height: 0.5,
          margin: const EdgeInsets.symmetric(horizontal: 12),
          color: Colors.grey.withAlpha(100),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Sub total\n',
                    style: GoogleFonts.montserrat(
                        fontSize: 16, color: AppResourses.appColors.grayColor),
                  ),
                  Text(
                    'GHS $subTotal\n',
                    style: GoogleFonts.montserrat(
                        fontSize: 16, color: AppResourses.appColors.darkColor),
                  ),
                ],
              ),
              ...wList
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Total',
                style: GoogleFonts.montserrat(
                    fontSize: 18, color: AppResourses.appColors.grayColor),
              ),
              Text(
                'GHS $total',
                style: GoogleFonts.montserrat(
                    fontSize: 18, color: AppResourses.appColors.darkColor),
              )
            ],
          ),
        ),
        Container(
          height: 0.5,
          margin: const EdgeInsets.symmetric(horizontal: 12),
          color: Colors.grey.withAlpha(100),
        ),
      ],
    );
  }

  Widget _itemListView() {
    return Container(
      margin: const EdgeInsets.only(top: 8, left: 12, right: 12),
      child: ListView.separated(
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return _basketItemWidget(index);
        },
        separatorBuilder: (context, index) {
          return const Divider(
            height: 10,
            color: Colors.transparent,
          );
        },
      ),
    );
  }

  void _increaseItemQty(int pos) {
    items[pos].quantity = items[pos].quantity + 1;
    _calculateCharges();
  }

  void _decreaseItemQty(int pos) {
    if ((items[pos].quantity - 1) <= 0) {
      return;
    }
    items[pos].quantity = items[pos].quantity - 1;
    _calculateCharges();
  }

  void _removeItem(int pos) {
    setState(() {
      items.removeAt(pos);
    });
    _calculateCharges();
  }

  Widget _basketItemWidget(int pos) {
    SelectedOrderItem item = items[pos];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration:
          BoxDecoration(border: Border.all(color: Colors.grey.withAlpha(40))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.network(
            item.product.imageUrl ?? "",
            fit: BoxFit.cover,
            width: 120,
            height: 150,
          ),
          Expanded(
              child: Container(
            height: 150,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      item.product.name ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.montserrat(
                          fontSize: 18,
                          color: AppResourses.appColors.darkColor),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    "${item.product.brand.name}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.montserrat(
                        fontSize: 16, color: AppResourses.appColors.grayColor),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    "${item.variant.currency} ${item.quantity * double.parse(item.variant.pricePerItem!)}",
                    style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.secondaryColor),
                  ),
                ),
                SizedBox(
                  height: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                          child: Container(
                        decoration: BoxDecoration(
                            border:
                                Border.all(color: Colors.grey.withAlpha(50)),
                            borderRadius: const BorderRadius.all(Radius.zero)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 40,
                              child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      elevation: 0,
                                      shape: const RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.all(Radius.zero))),
                                  onPressed: () {
                                    _decreaseItemQty(pos);
                                  },
                                  label: Icon(
                                    LineIcons.minus,
                                    size: 16,
                                    color:
                                        AppResourses.appColors.secondaryColor,
                                  )),
                            ),
                            Expanded(
                              child: Center(
                                child: Text(
                                  "${item.quantity} * ${item.variant.name}",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.montserrat(
                                      fontSize: 16,
                                      color: AppResourses.appColors.darkColor),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      padding: EdgeInsets.zero,
                                      shape: const RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.all(Radius.zero))),
                                  onPressed: () {
                                    _increaseItemQty(pos);
                                  },
                                  label: Icon(
                                    LineIcons.plus,
                                    size: 16,
                                    color:
                                        AppResourses.appColors.secondaryColor,
                                  )),
                            )
                          ],
                        ),
                      )),
                      SizedBox(
                        width: 32,
                        child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.zero,
                                elevation: 0,
                                shape: const RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.zero))),
                            onPressed: () {
                              _removeItem(pos);
                            },
                            label: const Icon(
                              Icons.delete_outline,
                              size: 24,
                              color: Colors.red,
                            )),
                      )
                    ],
                  ),
                )
              ],
            ),
          )),
        ],
      ),
    );
  }
}
