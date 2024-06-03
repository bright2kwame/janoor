import 'package:jaanor/api/reponse_data_parser.dart';

class OrderChargeItem {
  String id;
  String? name;
  String? amount;
  String? type;
  String? currency;

  OrderChargeItem({
    required this.id,
    required this.name,
    required this.amount,
    required this.type,
    required this.currency,
  });

  // factory method which helps to create instance of same class
  factory OrderChargeItem.fromJson(dynamic map) => OrderChargeItem(
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        name: ReponseDataParser.getJsonKey(map, "name"),
        amount: ReponseDataParser.getJsonKey(map, "amount").toString(),
        type: ReponseDataParser.getJsonKey(map, "charge_type"),
        currency: ReponseDataParser.getJsonKey(map, "currency"),
      );

  // factory method which helps to create instance of same class
  static List<OrderChargeItem> toListJson(dynamic map) {
    return (map as List).map((item) => OrderChargeItem.fromJson(item)).toList();
  }
}
