import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/order_item.dart';

class OrderPaymentItem {
  String? transactionId;
  OrderItem? orderItem;

  OrderPaymentItem({
    required this.transactionId,
    required this.orderItem,
  });

  static OrderPaymentItem fromJson(dynamic map) {
    var detail = OrderPaymentItem(
        transactionId: ReponseDataParser.getJsonKey(map, "transaction_id"),
        orderItem: OrderItem.fromJson(map["order"]));
    return detail;
  }
}
