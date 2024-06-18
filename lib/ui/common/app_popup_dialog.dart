import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_enums.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/invoice_item.dart';
import 'package:jaanor/model/order_item.dart';
import 'package:jaanor/model/product_brand_item.dart';
import 'package:jaanor/model/product_item.dart';
import 'package:jaanor/model/product_variant_item.dart';
import 'package:jaanor/model/transaction_item.dart';
import 'package:jaanor/ui/basket/order_util.dart';
import 'package:jaanor/ui/common/app_input_decorator.dart';
import 'package:jaanor/ui/common/primary_button.dart';
import 'package:jaanor/ui/common/size_config.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AppPopupDialog {
  BuildContext buildContext;
  AppPopupDialog({required this.buildContext});

  /*
   * @param 
   * present the dialog to the user with message without action
   * with param context
   */
  void presentDailog(String message,
      {String title = "Jaanor",
      String action = "OK",
      String cancelAction = "CANCEL",
      Function? onCompleted,
      Function? onCancelled}) {
    showCupertinoDialog(
        context: buildContext,
        barrierDismissible: true,
        builder: (context) {
          return AlertDialog(
            scrollable: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
            title: Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
            ),
            content: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style:
                    GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
              ),
            ),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        if (onCompleted != null) {
                          onCompleted();
                        }
                      },
                      child: Text(
                        action,
                        style: GoogleFonts.montserrat(),
                      )),
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        if (onCancelled != null) {
                          onCancelled();
                        }
                      },
                      child: Text(
                        cancelAction,
                        style: GoogleFonts.montserrat(color: Colors.grey),
                      ))
                ],
              )
            ],
          );
        });
  }

  Future<DateTime?> presentDatePicker(BuildContext context,
      {DateTime? initialDateTime, DateTime? lastDateTime}) async {
    DateTime now = DateTime.now();
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate:
          initialDateTime ?? DateTime(now.year, now.month, now.day + 7),
      firstDate: now,
      lastDate: lastDateTime ?? DateTime(now.year, now.month + 6, now.day),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
              dialogTheme: DialogTheme(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              colorScheme: ColorScheme.light(
                  primary: AppResourses.appColors.primaryColor),
              primaryColor: AppResourses.appColors.primaryColor,
              primaryColorDark: AppResourses.appColors.primaryColor,
              splashColor: AppResourses.appColors.primaryColor),
          child: child!,
        );
      },
    );
    return pickedDate;
  }

  Future<TimeOfDay?> presentTimePicker(BuildContext context) async {
    TimeOfDay? pickedDate = await showTimePicker(
      initialTime: TimeOfDay.now(),
      initialEntryMode: TimePickerEntryMode.input,
      context: context,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
              dialogTheme: const DialogTheme(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(2)))),
              colorScheme: ColorScheme.light(
                  primary: AppResourses.appColors.primaryColor),
              primaryColor: AppResourses.appColors.primaryColor,
              primaryColorDark: AppResourses.appColors.primaryColor,
              splashColor: AppResourses.appColors.primaryColor),
          child: child!,
        );
      },
    );
    return pickedDate;
  }

  void presentMessageView(
    String title,
    String action, {
    String? message = "",
    Function()? actionTaken,
  }) {
    showModalBottomSheet(
      context: buildContext,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                child: Text(
                  title,
                  style: GoogleFonts.montserrat(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16.0),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                child: Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(fontSize: 16),
                ),
              ),
              const SizedBox(height: 32.0),
              SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                  child: PrimaryButton(
                    text: action,
                    color: AppResourses.appColors.primaryColor,
                    onClick: () {
                      actionTaken!();
                      Navigator.of(context).pop();
                    },
                    size: const Size.fromHeight(44),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void presentBrandsFilterView(
    BuildContext context,
    List<ProductBrandItem> brands, {
    Function(ProductBrandItem item)? actionTaken,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  "Filter by Brands",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor),
                ),
              ),
              Container(
                height: 0.5,
                margin: const EdgeInsets.only(left: 0, right: 0, bottom: 16),
                color: Colors.grey.withAlpha(100),
              ),
              Column(
                children: List.generate(brands.length, (index) {
                  ProductBrandItem brand = brands[index];
                  return ListTile(
                    onTap: () {
                      actionTaken!(brand);
                      Navigator.of(context).pop();
                    },
                    title: Text(
                      brand.name ?? "",
                      style: GoogleFonts.montserrat(
                          fontSize: 16,
                          color: AppResourses.appColors.darkColor),
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                  );
                }),
              ),
              const SafeArea(
                child: SizedBox(height: 32.0),
              ),
            ],
          ),
        );
      },
    );
  }

  void presentVariantsView(
    BuildContext context,
    ProductItem item, {
    Function(ProductVariantItem item)? actionTaken,
  }) {
    List<ProductVariantItem> variants = item.variants ?? [];
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  "Select Item Variant: ${item.name}",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor),
                ),
              ),
              Container(
                height: 0.5,
                margin: const EdgeInsets.only(left: 0, right: 0, bottom: 16),
                color: Colors.grey.withAlpha(100),
              ),
              Column(
                children: List.generate(variants.length, (index) {
                  ProductVariantItem variantItem = variants[index];
                  return ListTile(
                    onTap: () {
                      actionTaken!(variantItem);
                      Navigator.of(context).pop();
                    },
                    title: Text.rich(
                      TextSpan(
                        text: '${variantItem.name}  / ',
                        style: GoogleFonts.montserrat(
                            fontSize: 16,
                            color: AppResourses.appColors.darkColor),
                        children: <TextSpan>[
                          TextSpan(
                              text:
                                  '${variantItem.currency} ${variantItem.pricePerItem}',
                              style: GoogleFonts.montserrat(
                                fontSize: 15,
                                color: AppResourses.appColors.secondaryColor,
                              )),
                        ],
                      ),
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                  );
                }),
              ),
              const SafeArea(
                child: SizedBox(height: 32.0),
              ),
            ],
          ),
        );
      },
    );
  }

  void presentOrderOptionsView(
    BuildContext context,
    OrderItem item, {
    Function(OrderAction item)? actionTaken,
  }) {
    List<String> options = [
      "Make Payment",
      "Track Order",
      "Update Delivery Address",
      "Share Order",
      "Cancel Order",
    ];
    List<OrderAction> optionsKeys = [
      OrderAction.payment,
      OrderAction.track,
      OrderAction.updateAddress,
      OrderAction.share,
      OrderAction.cancel,
    ];
    //payment made already
    if (item.paymentStatus == PaymentStatus.success.name) {
      options.remove("Make Payment");
      optionsKeys.remove(OrderAction.payment);

      options.remove("Cancel Order");
      optionsKeys.remove(OrderAction.cancel);
    } else {
      // options.remove("Track Order");
      // optionsKeys.remove(OrderAction.track);
    }
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  "Order: ${item.name}",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor),
                ),
              ),
              Container(
                height: 0.5,
                margin: const EdgeInsets.only(left: 0, right: 0, bottom: 16),
                color: Colors.grey.withAlpha(100),
              ),
              Column(
                children: List.generate(options.length, (index) {
                  String option = options[index];
                  return ListTile(
                    onTap: () {
                      Navigator.of(context).pop();
                      actionTaken!(optionsKeys[index]);
                    },
                    title: Text(
                      option,
                      style: GoogleFonts.montserrat(
                          fontSize: 16,
                          color: AppResourses.appColors.darkColor),
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                  );
                }),
              ),
              const SafeArea(
                child: SizedBox(height: 32.0),
              ),
            ],
          ),
        );
      },
    );
  }

  void presentOrderFrequencyView(
    BuildContext context, {
    Function(String item)? actionTaken,
  }) {
    List<String> frequencies = ["Weekly", "Bi-Weekly", "Monthly"];
    List<String> frequencyDays = ["7", "14", "28"];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  "Select Order Frequency",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor),
                ),
              ),
              Container(
                height: 0.5,
                margin: const EdgeInsets.only(left: 0, right: 0, bottom: 16),
                color: Colors.grey.withAlpha(100),
              ),
              Column(
                children: List.generate(frequencies.length, (index) {
                  String frequency = frequencies[index];
                  String frequencyDay = frequencyDays[index];
                  return ListTile(
                    onTap: () {
                      actionTaken!("$frequency@$frequencyDay");
                      Navigator.of(context).pop();
                    },
                    title: Text.rich(
                      TextSpan(
                        text: '$frequency  / ',
                        style: GoogleFonts.montserrat(
                            fontSize: 16,
                            color: AppResourses.appColors.darkColor),
                        children: <TextSpan>[
                          TextSpan(
                              text: "$frequencyDay Days",
                              style: GoogleFonts.montserrat(
                                fontSize: 15,
                                color: AppResourses.appColors.secondaryColor,
                              )),
                        ],
                      ),
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                  );
                }),
              ),
              const SafeArea(
                child: SizedBox(height: 32.0),
              ),
            ],
          ),
        );
      },
    );
  }

  void singleInputBottomView(
    BuildContext context,
    String title,
    String hint,
    Function(String item) actionTaken,
  ) {
    final TextEditingController inputController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  title,
                  textAlign: TextAlign.start,
                  style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor),
                ),
              ),
              Container(
                height: 0.5,
                margin: const EdgeInsets.only(left: 0, right: 0, bottom: 16),
                color: Colors.grey.withAlpha(100),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                child: TextFormField(
                  controller: inputController,
                  keyboardType: TextInputType.text,
                  style:
                      GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
                  decoration: AppInputDecorator.outlinedDecoration(hint),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 64),
                child: PrimaryButton(
                  text: "Save Changes",
                  onClick: () {
                    Navigator.of(context).pop();
                    String name = inputController.text.trim();
                    if (name.isNotEmpty) {
                      actionTaken(name);
                    }
                  },
                  size: Size((SizeConfig(context).screenW!) - 16, 50),
                  color: AppResourses.appColors.primaryColor,
                ),
              ),
              const SafeArea(
                child: SizedBox(height: 32.0),
              ),
            ],
          ),
        );
      },
    );
  }

  void orderCancelPromptView(
    Function(String item) actionTaken,
  ) {
    final TextEditingController inputController = TextEditingController();
    List<String> reasons = ["Items not right quality", "Late delivery"];
    showModalBottomSheet(
      context: buildContext,
      isScrollControlled: true,
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
      builder: (BuildContext context) {
        return Container(
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, bottom: 8, top: 16),
                child: Text(
                  "Before you cancel",
                  textAlign: TextAlign.start,
                  style: GoogleFonts.montserrat(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppResourses.appColors.darkColor),
                ),
              ),
              Container(
                height: 0.5,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                color: Colors.grey.withAlpha(100),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(reasons.length, (index) {
                  String reason = reasons[index];
                  return ListTile(
                    onTap: () {
                      actionTaken(reason);
                      Navigator.of(context).pop();
                    },
                    title: Text(
                      textAlign: TextAlign.start,
                      reason,
                      style: GoogleFonts.montserrat(
                          fontSize: 16,
                          color: AppResourses.appColors.darkColor),
                    ),
                  );
                }),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: TextFormField(
                  controller: inputController,
                  keyboardType: TextInputType.text,
                  style:
                      GoogleFonts.montserrat(fontSize: 16, color: Colors.black),
                  decoration:
                      AppInputDecorator.outlinedDecoration("Other Reason"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 32, left: 16, right: 16),
                child: PrimaryButton(
                  text: "Cancel Order",
                  onClick: () {
                    Navigator.of(context).pop();
                    String name = inputController.text.trim();
                    if (name.isNotEmpty) {
                      actionTaken(name);
                    }
                  },
                  size: Size((SizeConfig(context).screenW!) - 16, 50),
                  color: AppResourses.appColors.primaryColor,
                ),
              ),
              const SafeArea(
                child: SizedBox(height: 32.0),
              ),
            ],
          ),
        );
      },
    );
  }

  void presentInvoiceDetailView(
    InvoiceItem invoice,
    Function()? actionTaken,
  ) {
    showModalBottomSheet(
      context: buildContext,
      builder: (BuildContext context) {
        return Container(
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: Text(
                  "Invoice Detail",
                  style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: Image.asset(
                  AppResourses.appImages.iconInvoice,
                  height: 64,
                  width: 64,
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: Text(
                  "${invoice.totalAmount} ${invoice.currency}",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                      fontSize: 24,
                      color: AppResourses.appColors.primaryColor,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                child: Text(
                  "No. ${invoice.invoiceNumber}",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    color: AppResourses.appColors.grayColor,
                  ),
                ),
              ),
              Container(
                height: 0.5,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: Colors.grey.withAlpha(100),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Ref.",
                      textAlign: TextAlign.left,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    ),
                    Text(
                      invoice.transactionId ?? "",
                      textAlign: TextAlign.right,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Status",
                      textAlign: TextAlign.left,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    ),
                    Text(
                      invoice.status ?? "",
                      textAlign: TextAlign.right,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Date",
                      textAlign: TextAlign.left,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    ),
                    Text(
                      OrderUtil.parseOrderDate(
                          invoice.orderItem?.createdDate ?? ""),
                      textAlign: TextAlign.right,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 32.0),
              SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  child: PrimaryButton(
                    text: "Share Invoice",
                    onClick: () {},
                    size: Size((SizeConfig(context).screenW!) - 16, 50),
                    color: AppResourses.appColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void presentTransactionDetailView(
    TransactionItem item,
    Function()? actionTaken,
  ) {
    showModalBottomSheet(
      context: buildContext,
      builder: (BuildContext context) {
        return Container(
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: Image.asset(
                  AppResourses.appImages.iconInvoice,
                  height: 64,
                  width: 64,
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: Text(
                  "${item.debitAmount} ${item.currency}",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                      fontSize: 24,
                      color: AppResourses.appColors.primaryColor,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                height: 0.5,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: Colors.grey.withAlpha(100),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Ref.",
                      textAlign: TextAlign.left,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    ),
                    Text(
                      item.invoiceItem?.transactionId ?? "",
                      textAlign: TextAlign.right,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Status",
                      textAlign: TextAlign.left,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    ),
                    Text(
                      item.status ?? "",
                      textAlign: TextAlign.right,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Date",
                      textAlign: TextAlign.left,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    ),
                    Text(
                      OrderUtil.parseFullOrderDate(
                          item.invoiceItem?.orderItem?.createdDate ?? ""),
                      textAlign: TextAlign.right,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Method",
                      textAlign: TextAlign.left,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    ),
                    Text(
                      item.paymentMethod ?? "n/a",
                      textAlign: TextAlign.right,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Wallet",
                      textAlign: TextAlign.left,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    ),
                    Text(
                      item.senderCardType!.isNotEmpty
                          ? "${item.senderCardType} ${item.senderWallet}"
                          : "${item.senderWalletNetwork} ${item.senderWallet}",
                      textAlign: TextAlign.right,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: AppResourses.appColors.grayColor,
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 32.0),
              SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  child: PrimaryButton(
                    text: "Got It",
                    onClick: () {
                      Navigator.pop(context);
                    },
                    size: Size((SizeConfig(context).screenW!) - 16, 50),
                    color: AppResourses.appColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> startlaunchUrl(Uri url) async {
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> startSharingContent(String content,
      {String? title = "JAANOR - Modern way to do recurring shopping"}) async {
    await Share.share(content, subject: title);
  }
}
