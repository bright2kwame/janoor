import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/invoice_item.dart';

class TransactionItem {
  String? id;
  String? status;
  String? debitAmount;
  String? senderWallet;
  String? senderWalletNetwork;
  String? senderCardType;
  String? paymentMethod;
  String? date;
  String? currency;
  InvoiceItem? invoiceItem;

  TransactionItem({
    required this.id,
    required this.invoiceItem,
    required this.status,
    required this.currency,
    required this.senderWallet,
    required this.senderWalletNetwork,
    required this.senderCardType,
    required this.debitAmount,
    required this.date,
    required this.paymentMethod,
  });

  static TransactionItem fromJson(dynamic map) {
    return TransactionItem(
        paymentMethod: ReponseDataParser.getJsonKey(map, "payment_method"),
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        status: ReponseDataParser.getJsonKey(map, "transaction_status"),
        currency: ReponseDataParser.getJsonKey(map, "currency"),
        senderWallet: ReponseDataParser.getJsonKey(map, "sender_wallet_number"),
        senderWalletNetwork:
            ReponseDataParser.getJsonKey(map, "sender_wallet_network"),
        senderCardType:
            ReponseDataParser.getJsonKey(map, "card_type").toString(),
        debitAmount:
            ReponseDataParser.getJsonKey(map, "debit_amount").toString(),
        date: ReponseDataParser.getJsonKey(map, "transaction_date").toString(),
        invoiceItem: InvoiceItem.fromJson(map["invoice"]));
  }

  static List<TransactionItem> toListJson(dynamic map) {
    return (map as List).map((item) => TransactionItem.fromJson(item)).toList();
  }
}
