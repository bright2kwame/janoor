import 'package:dio/dio.dart';
import 'package:jaanor/api/api_exception.dart';
import 'package:jaanor/api/api_response_handler.dart';
import 'package:jaanor/api/order/order_call.dart';
import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/api_result.dart';
import 'package:jaanor/model/detail_item.dart';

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
  Future<DetailItem> create(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleMessageResult(response);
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
