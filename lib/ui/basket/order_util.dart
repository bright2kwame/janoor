import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_collage/image_collage.dart';
import 'package:intl/intl.dart';
import 'package:jaanor/common/app_enums.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/order_history_item.dart';
import 'package:jaanor/model/order_item.dart';
import 'package:jaanor/model/product_brand_item.dart';
import 'package:jaanor/model/product_item.dart';
import 'package:jaanor/model/product_variant_item.dart';

class OrderUtil {
  static Widget basicProductWidget(
      ProductItem item, Function(ProductAction action) actionTaken) {
    return Container(
      margin: const EdgeInsets.all(2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Image.network(
              item.imageUrl ?? "",
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                elevation: 0,
                backgroundColor: AppResourses.appColors.grayColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(0),
                )),
            onPressed: () {
              actionTaken(ProductAction.custom);
            },
            child: Text(
              " + Add to Basket",
              style: GoogleFonts.montserrat(
                  color: AppResourses.appColors.whiteColor),
            ),
          )
        ],
      ),
    );
  }

  //view of the upcoming order item
  static Widget productView(
      ProductItem productItem, Function(ProductAction action) actionTaken) {
    ProductVariantItem productVariantItem = productItem.variants!.first;
    ProductBrandItem brandItem = productItem.brand;
    return Container(
      margin: const EdgeInsets.all(2),
      decoration:
          BoxDecoration(border: Border.all(color: Colors.grey.withAlpha(40))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Image.network(
              productItem.imageUrl ?? "",
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          ListTile(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
            title: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              child: Text(
                productItem.name ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.montserrat(
                    color: AppResourses.appColors.darkColor, fontSize: 18),
              ),
            ),
            trailing: SizedBox(
              width: 30,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(30, 30),
                    elevation: 0,
                    backgroundColor: AppResourses.appColors.grayColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    )),
                onPressed: () {
                  actionTaken(ProductAction.add);
                },
                child: Text(
                  "+",
                  style: GoogleFonts.montserrat(
                      color: AppResourses.appColors.whiteColor),
                ),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              child: Text.rich(
                TextSpan(
                  text:
                      '${productVariantItem.currency} ${productVariantItem.pricePerItem} / ',
                  style: GoogleFonts.montserrat(
                      fontSize: 15, color: AppResourses.appColors.primaryColor),
                  children: <TextSpan>[
                    TextSpan(
                        text: '${productVariantItem.name}',
                        style: GoogleFonts.montserrat(
                          fontSize: 15,
                          color: AppResourses.appColors.darkColor,
                        )),
                    TextSpan(
                        text: '\nBrand: ${brandItem.name}',
                        style: GoogleFonts.montserrat(
                          fontSize: 14,
                          color: AppResourses.appColors.grayColor,
                        )),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  //view for the the history item
  static Widget orderHistoryItemView(
      OrderHistoryItem orderItem, Function(OrderAction action) actionTaken) {
    String formattedDate = parseAtOrderDate(orderItem.order.deliveryDate ?? "");

    return Container(
      decoration:
          BoxDecoration(border: Border.all(color: Colors.grey.withAlpha(40))),
      child: ListTile(
        onTap: () {},
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            height: 50,
            width: 50,
            child: Center(
              child: Image.network(
                orderItem.order.items.first.imageUrl ?? "",
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          child: Text.rich(
            TextSpan(
              text: '${orderItem.order.currency} ',
              style: GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
              children: <TextSpan>[
                TextSpan(
                  text:
                      orderItem.order.orderTotalAmount.toString().split(".")[0],
                  style: GoogleFonts.montserrat(
                    fontSize: 14,
                    color: AppResourses.appColors.grayColor,
                  ),
                ),
                TextSpan(
                  text:
                      '.${orderItem.order.orderTotalAmount.toString().split(".")[1]}',
                  style: GoogleFonts.montserrat(
                    fontSize: 12,
                    color: AppResourses.appColors.grayColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          child: Text.rich(
            TextSpan(
              text: 'Date: ',
              style: GoogleFonts.montserrat(fontSize: 14, color: Colors.black),
              children: <TextSpan>[
                TextSpan(
                    text: formattedDate,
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
    );
  }

  //upcoming items
  static Widget upcomingOrderItemView(
      OrderItem orderItem, Function(OrderAction action) actionTaken) {
    String formattedDate = parseAtOrderDate(orderItem.deliveryDate ?? "");
    return ListTile(
      onTap: () {
        actionTaken(OrderAction.selected);
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      leading: SizedBox(
        height: 80,
        width: 80,
        child: ImageCollage(
          showMoreTextStyle:
              GoogleFonts.montserrat(color: Colors.white, fontSize: 12),
          noImageTextStyle:
              GoogleFonts.montserrat(color: Colors.black, fontSize: 12),
          images: orderItem.items
              .map((item) => Img(image: item.imageUrl!))
              .toList(),
          onClick: (clickedImage, images) {},
        ),
      ),
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Text(
          orderItem.name ?? "",
          style: GoogleFonts.montserrat(
              fontSize: 16,
              color: AppResourses.appColors.darkColor,
              fontWeight: FontWeight.bold),
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Text.rich(
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          TextSpan(
            text: formattedDate,
            style: GoogleFonts.montserrat(fontSize: 15, color: Colors.black),
            children: <TextSpan>[
              TextSpan(
                  text: "\n${orderItem.deliveryAddress}",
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
    );
  }

  static String parseAtOrderDate(String rawDate) {
    DateTime parsedDate = DateTime.parse(rawDate);
    String formattedDate =
        "${DateFormat.yMMMEd().format(parsedDate)} at ${DateFormat.j().format(parsedDate)}";
    return formattedDate;
  }

  static String parseOrderDate(String rawDate) {
    DateTime parsedDate = DateTime.parse(rawDate);
    String formattedDate = DateFormat.yMMMEd().format(parsedDate);
    return formattedDate;
  }

  static String parseFullOrderDate(String rawDate) {
    DateTime parsedDate = DateTime.parse(rawDate);
    String formattedDate = DateFormat.yMMMEd().format(parsedDate);
    String formattedTime = DateFormat.jm().format(parsedDate);
    return "$formattedDate • $formattedTime";
  }
}
