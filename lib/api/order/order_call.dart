import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/api_result.dart';
import 'package:jaanor/model/detail_item.dart';
import 'package:jaanor/model/order_payment_item.dart';

abstract class OrderCall {
  Future<OrderResult> upcomings(ApiRequest request);
  Future<OrderHistoryItemResult> history(ApiRequest request);
  Future<TransactionItemResult> transactions(ApiRequest request);
  Future<OrderPaymentItem> create(ApiRequest request);
  Future<DetailItem> update(ApiRequest request);
  Future<DetailItem> checkPaymentStatus(ApiRequest request);
  Future<DetailItem> cancel(ApiRequest request);
  Future<OrderChargeResult> charges(ApiRequest request);
  Future<InvoiceItemResult> invoices(ApiRequest request);
}
