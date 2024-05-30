import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/order_item.dart';

class OrderHistoryItem {
  String id;
  OrderItem order;

  OrderHistoryItem({
    required this.id,
    required this.order,
  });

  // factory method which helps to create instance of same class
  factory OrderHistoryItem.fromJson(dynamic map) => OrderHistoryItem(
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        order: OrderItem.fromJson(map["order"]),
      );

  // factory method which helps to create instance of same class
  static List<OrderHistoryItem> toListJson(dynamic map) {
    return (map as List)
        .map((item) => OrderHistoryItem.fromJson(item))
        .toList();
  }
}
