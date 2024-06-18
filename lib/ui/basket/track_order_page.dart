import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_collage/image_collage.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/order_item.dart';
import 'package:jaanor/model/order_stage_item.dart';
import 'package:jaanor/ui/basket/order_util.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';

class TrackOrderPage extends StatefulWidget {
  final OrderItem orderItem;
  const TrackOrderPage({super.key, required this.orderItem});

  @override
  State<TrackOrderPage> createState() => _TrackOrderPageState();
}

class _TrackOrderPageState extends State<TrackOrderPage> {
  List<OrderStageItem> orderStages = [
    OrderStageItem(
        name: "Pending Payment",
        isFilled: false,
        type: "pending_payment",
        info: "Pending fo client to make payment"),
    OrderStageItem(
        name: "Paid",
        isFilled: false,
        type: "paid",
        info: "Payment received successfuly for order"),
    OrderStageItem(
        name: "Shopped",
        isFilled: false,
        type: "shopped",
        info: "Items shopped for"),
    OrderStageItem(
        name: "Delivery Assigned",
        isFilled: false,
        type: "assigned",
        info: "Delivery has been assigned to rider"),
    OrderStageItem(
        name: "Delivery In Progress",
        isFilled: false,
        type: "progress",
        info: "Delivery in progress at the moment"),
    OrderStageItem(
        name: "Delivery Done",
        isFilled: false,
        type: "done",
        info: "Delivery completed successfuly")
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
  }

  Future<void> _uiReady(BuildContext buildContext) async {
    _updateStages();
  }

  void _updateStages() {
    bool isFilled = true;
    for (var i = 0; i < orderStages.length - 1; i++) {
      orderStages[i].isFilled = isFilled;
      isFilled = orderStages[i].name!.toLowerCase() ==
          widget.orderItem.status!.toLowerCase();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.blankBar(
        title: "Track Order Progress",
        backgroundColor: Colors.white,
      ),
      body: _mainView(),
    );
  }

  Widget _mainView() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_orderItemView(), _orderTrackView()],
      ),
    );
  }

  Widget _orderItemView() {
    String formattedDate =
        OrderUtil.parseAtOrderDate(widget.orderItem.deliveryDate ?? "");

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration:
          BoxDecoration(border: Border.all(color: Colors.grey.withAlpha(40))),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 150,
              width: 150,
              child: ImageCollage(
                margin: const EdgeInsets.all(8),
                showMoreTextStyle:
                    GoogleFonts.montserrat(color: Colors.white, fontSize: 12),
                noImageTextStyle:
                    GoogleFonts.montserrat(color: Colors.black, fontSize: 12),
                images: widget.orderItem.items
                    .map((item) => Img(image: item.imageUrl!))
                    .toList(),
                onClick: (clickedImage, images) {},
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(widget.orderItem.name ?? "",
                  style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(widget.orderItem.deliveryAddress ?? "",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: AppResourses.appColors.darkColor)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(formattedDate,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: AppResourses.appColors.darkColor)),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16, left: 8, right: 8),
              child: Text("ORDER STATUS",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor)),
            )
          ],
        ),
      ),
    );
  }

  Widget _orderTrackView() {
    return Container(
        margin: const EdgeInsets.only(left: 64, right: 16),
        child: ListView.separated(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            OrderStageItem item = orderStages[index];
            return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                    width: 32,
                    height: 100,
                    child: Stack(
                      children: [
                        Positioned(
                            top: 4,
                            bottom: 0,
                            left: 12,
                            right: 12,
                            child: index == orderStages.length - 1
                                ? Container()
                                : Container(
                                    width: 8,
                                    color: item.isFilled == true
                                        ? AppResourses.appColors.primaryColor
                                        : Colors.grey,
                                  )),
                        Positioned(
                            left: 0,
                            right: 0,
                            top: 0,
                            child: Container(
                              height: 32,
                              width: 32,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: item.isFilled == true
                                    ? AppResourses.appColors.primaryColor
                                    : Colors.grey,
                              ),
                              child: const Icon(
                                Icons.done,
                                color: Colors.white,
                              ),
                            ))
                      ],
                    )),
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 8),
                      child: Text.rich(
                        TextSpan(
                          text: orderStages[index].name,
                          style: GoogleFonts.montserrat(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                          children: <TextSpan>[
                            TextSpan(
                                text: '\n${orderStages[index].info}',
                                style: GoogleFonts.montserrat(
                                  fontSize: 14,
                                  color: AppResourses.appColors.grayColor,
                                )),
                          ],
                        ),
                      )),
                )
              ],
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              height: 0,
              color: Colors.transparent,
            );
          },
          itemCount: orderStages.length,
        ));
  }
}
