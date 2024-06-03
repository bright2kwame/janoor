import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/invoice_item.dart';
import 'package:jaanor/model/notification_item.dart';
import 'package:jaanor/model/order_charge_item.dart';
import 'package:jaanor/model/order_history_item.dart';
import 'package:jaanor/model/order_item.dart';
import 'package:jaanor/model/product_brand_item.dart';
import 'package:jaanor/model/product_category_item.dart';
import 'package:jaanor/model/product_item.dart';
import 'package:jaanor/model/transaction_item.dart';
import 'package:jaanor/model/user_item.dart';

class ProductResult {
  List<ProductItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  ProductResult(
      {required this.list, this.count, this.nextUrl, this.previousUrl});

  factory ProductResult.fromJson(dynamic map) => ProductResult(
        list: ProductItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}

class ProductCategoryResult {
  List<ProductCategoryItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  ProductCategoryResult(
      {required this.list, this.count, this.nextUrl, this.previousUrl});

  factory ProductCategoryResult.fromJson(dynamic map) => ProductCategoryResult(
        list: ProductCategoryItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}

class ProductBrandResult {
  List<ProductBrandItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  ProductBrandResult(
      {required this.list, this.count, this.nextUrl, this.previousUrl});

  factory ProductBrandResult.fromJson(dynamic map) => ProductBrandResult(
        list: ProductBrandItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}

class OrderResult {
  List<OrderItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  OrderResult({required this.list, this.count, this.nextUrl, this.previousUrl});

  factory OrderResult.fromJson(dynamic map) => OrderResult(
        list: OrderItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}

class OrderChargeResult {
  List<OrderChargeItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  OrderChargeResult(
      {required this.list, this.count, this.nextUrl, this.previousUrl});

  factory OrderChargeResult.fromJson(dynamic map) => OrderChargeResult(
        list: OrderChargeItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}

class UserResult {
  List<UserItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  UserResult({required this.list, this.count, this.nextUrl, this.previousUrl});

  factory UserResult.fromJson(dynamic map) => UserResult(
        list: UserItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}

class NotificationResult {
  List<NotificationItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  NotificationResult(
      {required this.list, this.count, this.nextUrl, this.previousUrl});

  factory NotificationResult.fromJson(dynamic map) => NotificationResult(
        list: NotificationItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}

class OrderHistoryItemResult {
  List<OrderHistoryItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  OrderHistoryItemResult(
      {required this.list, this.count, this.nextUrl, this.previousUrl});

  factory OrderHistoryItemResult.fromJson(dynamic map) =>
      OrderHistoryItemResult(
        list: OrderHistoryItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}

class InvoiceItemResult {
  List<InvoiceItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  InvoiceItemResult(
      {required this.list, this.count, this.nextUrl, this.previousUrl});

  factory InvoiceItemResult.fromJson(dynamic map) => InvoiceItemResult(
        list: InvoiceItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}

class TransactionItemResult {
  List<TransactionItem>? list;
  int? count = 0;
  String? nextUrl = "";
  String? previousUrl = "";

  TransactionItemResult(
      {required this.list, this.count, this.nextUrl, this.previousUrl});

  factory TransactionItemResult.fromJson(dynamic map) => TransactionItemResult(
        list: TransactionItem.toListJson(map["results"]),
        count: ReponseDataParser.getJsonKey(map, "count"),
        nextUrl: ReponseDataParser.getJsonKey(map, "next"),
        previousUrl: ReponseDataParser.getJsonKey(map, "previous"),
      );
}
