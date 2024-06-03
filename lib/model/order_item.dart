import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/product_item.dart';

class OrderItem {
  String id;
  String? name;
  String? deliveryAddress;
  String? deliveryDate;
  String? createdDate;
  String? orderSubTotal;
  String? serviceCharge;
  String? currency;
  String? orderTotalAmount;
  List<ProductItem> items;
  String? paymentStatus;
  String? status;
  String? paymentLink;
  String? transactionId;

  OrderItem(
      {required this.id,
      required this.name,
      required this.deliveryAddress,
      required this.deliveryDate,
      required this.createdDate,
      required this.orderSubTotal,
      required this.serviceCharge,
      required this.currency,
      required this.items,
      this.paymentLink,
      this.paymentStatus,
      this.transactionId,
      this.status,
      required this.orderTotalAmount});

  // factory method which helps to create instance of same class
  factory OrderItem.fromJson(dynamic map) => OrderItem(
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        name: ReponseDataParser.getJsonKey(map, "basket_name"),
        deliveryAddress:
            ReponseDataParser.getJsonKey(map["delivery_address"], "address"),
        deliveryDate:
            ReponseDataParser.getJsonKey(map, "next_delivery_date_and_time"),
        createdDate: ReponseDataParser.getJsonKey(map, "date_created"),
        orderSubTotal: ReponseDataParser.getJsonKey(map, "sub_total_amount"),
        paymentLink: ReponseDataParser.getJsonKey(map, "payment_link"),
        paymentStatus: ReponseDataParser.getJsonKey(map, "payment_status"),
        status: ReponseDataParser.getJsonKey(map, "status"),
        serviceCharge: ReponseDataParser.getJsonKey(map, "delivery_amount"),
        currency: ReponseDataParser.getJsonKey(map, "currency"),
        transactionId: ReponseDataParser.getJsonKey(map, "transaction_id"),
        items: (map["order_items"] as List)
            .map((item) => ProductItem.fromJson(
                ((item as Map<String, dynamic>)["product"])))
            .toList(),
        orderTotalAmount: ReponseDataParser.getJsonKey(map, "total_amount"),
      );

  // factory method which helps to create instance of same class
  static List<OrderItem> toListJson(dynamic map) {
    return (map as List).map((item) => OrderItem.fromJson(item)).toList();
  }
}
