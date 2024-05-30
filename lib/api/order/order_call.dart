import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/api_result.dart';
import 'package:jaanor/model/detail_item.dart';

abstract class OrderCall {
  Future<OrderResult> upcomings(ApiRequest request);
  Future<OrderHistoryItemResult> history(ApiRequest request);
  Future<DetailItem> create(ApiRequest request);
  Future<DetailItem> update(ApiRequest request);
  Future<DetailItem> cancel(ApiRequest request);
  Future<OrderChargeResult> charges(ApiRequest request);
}
