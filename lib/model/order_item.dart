import 'package:jaanor/api/reponse_data_parser.dart';

class OrderItem {
  String id;
  String? deliveryAddress;
  String? deliveryDate;
  String? deliveryTime;
  String? orderSubTotal;
  String? deliveryAmount;
  String? serviceCharge;
  String? currency;
  String? orderTotalAmount;

  OrderItem(
      {required this.id,
      required this.deliveryAddress,
      required this.deliveryDate,
      required this.deliveryTime,
      required this.orderSubTotal,
      required this.deliveryAmount,
      required this.serviceCharge,
      required this.currency,
      required this.orderTotalAmount});

  // factory method which helps to create instance of same class
  factory OrderItem.fromJson(dynamic map) => OrderItem(
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        deliveryAddress: ReponseDataParser.getJsonKey(map, "name"),
        deliveryDate: ReponseDataParser.getJsonKey(map, "deliveryDate"),
        deliveryTime: ReponseDataParser.getJsonKey(map, "name"),
        orderSubTotal: ReponseDataParser.getJsonKey(map, "name"),
        deliveryAmount: ReponseDataParser.getJsonKey(map, "deliveryDate"),
        serviceCharge: ReponseDataParser.getJsonKey(map, "name"),
        currency: ReponseDataParser.getJsonKey(map, "name"),
        orderTotalAmount: ReponseDataParser.getJsonKey(map, "deliveryDate"),
      );

  // factory method which helps to create instance of same class
  static List<OrderItem> toListJson(dynamic map) {
    return (map as List).map((item) => OrderItem.fromJson(item)).toList();
  }
}
