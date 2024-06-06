import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:jaanor/api/api_exception.dart';
import 'package:jaanor/api/order/order_call.dart';
import 'package:jaanor/common/app_navigate.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/ui/basket/order_created_page.dart';
import 'package:jaanor/ui/common/app_fullscreen_progree_view.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/app_popup_dialog.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:jaanor/ui/common/location_picker_page.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:line_icons/line_icons.dart';
import 'package:simple_toast_message/simple_toast.dart';

class SetupBasketPage extends StatefulWidget {
  final Map<String, dynamic> payload;
  final bool isOnboarding;
  const SetupBasketPage(
      {super.key, required this.payload, required this.isOnboarding});

  @override
  State<SetupBasketPage> createState() => _SetupBasketPageState();
}

class _SetupBasketPageState extends State<SetupBasketPage> {
  final TextEditingController _basketNameController = TextEditingController();
  final TextEditingController _deliveryDateController = TextEditingController();
  final TextEditingController _deliveryFrequencyController =
      TextEditingController();
  final TextEditingController _deliveryLocationController =
      TextEditingController();

  var orderCall = GetIt.instance.get<OrderCall>();
  bool isLoading = false;

  String deliveryDateTime = "";
  String deliveryFrequency = "";
  String deliveryAddress = "";
  String deliveryLat = "";
  String deliveryLon = "";

  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  late UserItem? userItem;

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
    DateTime dateTime = DateTime.now()
        .add(const Duration(days: 7))
        .copyWith(hour: 12, minute: 0);
    deliveryDateTime = DateFormat("yyyy-MM-dd'T'HH:mm").format(dateTime);

    _deliveryDateController.text =
        "${DateFormat.yMMMEd().format(dateTime)} at ${DateFormat.j().format(dateTime)}";

    _deliveryFrequencyController.text = "Weekly";
    deliveryFrequency = "7";
  }

  void _createBasket(String name) {
    setState(() {
      isLoading = true;
    });
    Map<String, dynamic> dataIn = widget.payload;
    dataIn.putIfAbsent("basket_name", () => name);
    dataIn.putIfAbsent("delivery_date_and_time", () => deliveryDateTime);
    dataIn.putIfAbsent("delivery_frequency_value", () => deliveryFrequency);
    dataIn.putIfAbsent("contact_number", () => userItem?.phoneNumber);
    dataIn.putIfAbsent("latitude", () => deliveryLat);
    dataIn.putIfAbsent("longitude", () => deliveryLon);
    dataIn.putIfAbsent("gps_address", () => "");
    dataIn.putIfAbsent("address", () => deliveryAddress);
    var authRequest =
        ApiRequest(url: AppResourses.appStrings.orderCreateUrl, data: dataIn);
    orderCall.create(authRequest).whenComplete(() {
      setState(() {
        isLoading = false;
      });
    }).then((result) {
      dataIn.putIfAbsent("transaction_id", () => result.transactionId);
      dataIn.putIfAbsent(
          "payment_link", () => result.orderItem?.paymentLink ?? "");
      _showSuccessMessage(dataIn);
    }).onError((error, stackTrace) {
      _showErrorMessage((error as ApiException).message);
    });
  }

  void _showSuccessMessage(Map<String, dynamic> dataIn) {
    AppNavigate(context).navigateWidgetPush(
      OrderCreatedPage(
        payload: dataIn,
        isOnboarding: widget.isOnboarding,
      ),
      callback: (p0) {},
    );
  }

  void _showErrorMessage(String message) {
    AppPopupDialog(buildContext: context).presentDailog(message);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar.onBoardBar(
            title: "Order Information",
            backgroundColor: Colors.white,
            closingAction: () {
              Navigator.of(context).pop();
            }),
        backgroundColor: AppResourses.appColors.whiteColor,
        body: isLoading
            ? const AppFullScreenProgressView(
                message: "Processing your request...")
            : _parentView());
  }

  Widget _parentView() {
    return Column(
      children: [
        Expanded(child: _mainView()),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: PrimaryButton(
              text: "Proceed",
              onClick: _addBasketItem,
              size: Size((SizeConfig(context).screenW!) - 16, 50),
              color: AppResourses.appColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  void _addBasketItem() {
    String basketName = _basketNameController.text.trim();
    if (basketName.isEmpty ||
        deliveryAddress.isEmpty ||
        deliveryLat.isEmpty ||
        deliveryLon.isEmpty) {
      SimpleToast.showInfoToast(
          context, "Order", "Provide required fields and continue");
      return;
    }

    _createBasket(basketName);
  }

  Future<void> _startDatePicker() async {
    DateTime? dateTime =
        await AppPopupDialog(buildContext: context).presentDatePicker(context);
    if (dateTime != null) {
      _startTimePicker(dateTime);
    }
  }

  Future<void> _startTimePicker(DateTime dateTime) async {
    TimeOfDay? timeOfDay =
        await AppPopupDialog(buildContext: context).presentTimePicker(context);
    if (timeOfDay != null) {
      deliveryDateTime =
          "${DateFormat("yyyy-MM-dd").format(dateTime)}'T'${timeOfDay.hour}:${timeOfDay.minute}";

      setState(() {
        _deliveryDateController.text =
            "${DateFormat.yMMMEd().format(dateTime)} at ${timeOfDay.hour}:${timeOfDay.minute}";
      });
    }
  }

  void _startFrequencyPicker() {
    AppPopupDialog(buildContext: context).presentOrderFrequencyView(context,
        actionTaken: (String freq) {
      _deliveryFrequencyController.text = freq.split("@")[0];
      deliveryFrequency = freq.split("@")[1];
    });
  }

  void _startAddressPicker() {
    AppNavigate(context).navigateWidgetPush(LocationPickerPage(
      locationData: (data) {
        deliveryAddress = data.address;
        deliveryLat = data.latLong.latitude.toString();
        deliveryLon = data.latLong.longitude.toString();
        _deliveryLocationController.text = deliveryAddress;
      },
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
                const EdgeInsets.only(left: 16, right: 16, bottom: 0, top: 32),
            child: Text(
              "Wait a minute",
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 32),
            child: Text.rich(
              TextSpan(
                text:
                    'Help us identify this order by providing us some details. ',
                style:
                    GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
                children: <TextSpan>[
                  TextSpan(
                      text:
                          'The name should be something you can easily identify.',
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        color: AppResourses.appColors.grayColor,
                      )),
                ],
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 4, top: 8),
            child: Text(
              "How do you want us to call this order?",
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: TextFormField(
              controller: _basketNameController,
              keyboardType: TextInputType.text,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
              decoration: AppInputDecorator.outlinedDecoration("Order Name"),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 4, top: 32),
            child: Text(
              "What date in the month should we start delivering the items?",
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: TextFormField(
              controller: _deliveryDateController,
              readOnly: true,
              keyboardType: TextInputType.text,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
              decoration:
                  AppInputDecorator.pickerInputDecoration("Delivery Date", () {
                _startDatePicker();
              }),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 4, top: 32),
            child: Text(
              "How often should we deliver the items?",
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: GestureDetector(
              onTap: _startFrequencyPicker,
              child: TextFormField(
                controller: _deliveryFrequencyController,
                readOnly: true,
                enabled: false,
                keyboardType: TextInputType.text,
                style:
                    GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
                decoration: AppInputDecorator.pickerInputDecoration(
                    "Delivery Frequency", () {
                  _startFrequencyPicker();
                }, pickerIcon: LineIcons.arrowDown),
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 4, top: 32),
            child: Text(
              "Tell us the delivery location. Be precise as you can. We don't want to miss you",
              style: GoogleFonts.montserrat(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: GestureDetector(
              onTap: _startAddressPicker,
              child: TextFormField(
                controller: _deliveryLocationController,
                readOnly: true,
                enabled: false,
                keyboardType: TextInputType.text,
                style:
                    GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
                decoration: AppInputDecorator.pickerInputDecoration(
                    "Delivery Address", () {
                  _startAddressPicker();
                }, pickerIcon: LineIcons.searchLocation),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
