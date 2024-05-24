import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/order_item.dart';
import 'package:jaanor/model/product_brand_item.dart';
import 'package:jaanor/model/product_item.dart';
import 'package:jaanor/model/product_variant_item.dart';
import 'package:jaanor/ui/common/primary_button.dart';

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
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
            ),
            content: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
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
                        style: GoogleFonts.roboto(),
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
                        style: GoogleFonts.roboto(color: Colors.grey),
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
      context: context,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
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
                  style: GoogleFonts.roboto(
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
                  style: GoogleFonts.roboto(fontSize: 16),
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
                  style: GoogleFonts.roboto(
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
                      style: GoogleFonts.roboto(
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
                  style: GoogleFonts.roboto(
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
                        style: GoogleFonts.roboto(
                            fontSize: 16,
                            color: AppResourses.appColors.darkColor),
                        children: <TextSpan>[
                          TextSpan(
                              text:
                                  '${variantItem.currency} ${variantItem.pricePerItem}',
                              style: GoogleFonts.roboto(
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
    Function(String item)? actionTaken,
  }) {
    List<String> options = [
      "Make Payment",
      "Update Delivery Address",
      "Share Order",
      "Cancel Order",
    ];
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
                  style: GoogleFonts.roboto(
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
                      actionTaken!(option);
                      Navigator.of(context).pop();
                    },
                    title: Text(
                      option,
                      style: GoogleFonts.roboto(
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
    List<String> frequencyDays = ["7 Days", "14 Days", "28 Days"];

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
                  style: GoogleFonts.roboto(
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
                        style: GoogleFonts.roboto(
                            fontSize: 16,
                            color: AppResourses.appColors.darkColor),
                        children: <TextSpan>[
                          TextSpan(
                              text: frequencyDay,
                              style: GoogleFonts.roboto(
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
}
