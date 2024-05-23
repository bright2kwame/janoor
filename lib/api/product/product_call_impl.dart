import 'package:dio/dio.dart';
import 'package:jaanor/api/api_exception.dart';
import 'package:jaanor/api/api_response_handler.dart';
import 'package:jaanor/api/product/product_call.dart';
import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/api_result.dart';

class ProductCallImpl extends ProductCall {
  late Dio dio;

  ProductCallImpl(Dio dioIn) {
    dio = dioIn;
  }

  @override
  Future<ProductBrandResult> brands(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleProductBrandResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<ProductCategoryResult> categories(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleProductCategoryResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<ProductResult> products(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      print("Products: " + response.data.toString());
      return ApiResponseHandler.handleProductResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }
}
