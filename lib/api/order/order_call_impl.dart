import 'package:dio/dio.dart';
import 'package:jaanor/api/api_exception.dart';
import 'package:jaanor/api/api_response_handler.dart';
import 'package:jaanor/api/order/order_call.dart';
import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/api_result.dart';
import 'package:jaanor/model/detail_item.dart';
import 'package:jaanor/model/order_payment_item.dart';

class OrderCallImpl extends OrderCall {
  late Dio dio;

  OrderCallImpl(Dio dioIn) {
    dio = dioIn;
  }

  @override
  Future<OrderChargeResult> charges(ApiRequest request) async {
    try {
      final response = await dio.get(request.url);
      print("Charges: " + response.data.toString());
      return ApiResponseHandler.handleOrderChargesResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<OrderResult> upcomings(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      print("Upcoming: " + response.data.toString());
      return ApiResponseHandler.handleOrderResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<OrderHistoryItemResult> history(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      print("History: " + response.data.toString());
      return ApiResponseHandler.handleOrderHistoryResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<TransactionItemResult> transactions(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      print("Transactions: " + response.data.toString());
      return ApiResponseHandler.handleTransactionResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<InvoiceItemResult> invoices(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      print("Invoices: " + response.data.toString());
      return ApiResponseHandler.handleOrderInvoiceResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<OrderPaymentItem> create(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleOrderPayment(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> update(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleMessageResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> checkPaymentStatus(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      String status = ReponseDataParser.getJsonKey(
          response.data["results"], "transaction_status");
      return DetailItem(result: status);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> cancel(ApiRequest request) async {
    try {
      final response = await dio.delete(request.url, data: request.data);
      return ApiResponseHandler.handleMessageResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }
}
