import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/order_item.dart';

class InvoiceItem {
  String? id;
  String? status;
  String? invoiceNumber;
  String? transactionId;
  String? totalAmount;
  String? paidAmount;
  String? currency;
  OrderItem? orderItem;

  InvoiceItem({
    required this.id,
    required this.orderItem,
    required this.status,
    required this.currency,
    required this.invoiceNumber,
    required this.transactionId,
    required this.totalAmount,
    required this.paidAmount,
  });

  static InvoiceItem fromJson(dynamic map) {
    return InvoiceItem(
        transactionId: ReponseDataParser.getJsonKey(map, "transaction_id"),
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        status: ReponseDataParser.getJsonKey(map, "status"),
        currency: ReponseDataParser.getJsonKey(map, "currency"),
        invoiceNumber: ReponseDataParser.getJsonKey(map, "invoice_number"),
        totalAmount:
            ReponseDataParser.getJsonKey(map, "total_amount").toString(),
        paidAmount: ReponseDataParser.getJsonKey(map, "paid_amount").toString(),
        orderItem: OrderItem.fromJson(map["order"]));
  }

  static List<InvoiceItem> toListJson(dynamic map) {
    return (map as List).map((item) => InvoiceItem.fromJson(item)).toList();
  }
}
