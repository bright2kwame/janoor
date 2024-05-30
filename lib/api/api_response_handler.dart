import 'package:dio/dio.dart';
import 'package:jaanor/api/api_exception.dart';
import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/api_result.dart';
import 'package:jaanor/model/detail_item.dart';
import 'package:jaanor/model/user_item.dart';

class ApiResponseHandler {
  static DetailItem handleMessageResult(Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return DetailItem.fromMessageJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail"));
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static DetailItem handleDetailResult(Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return DetailItem.fromJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail"));
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static DetailItem handleFileResult(Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return DetailItem.fromFileJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail"));
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static UserItem handleUserResult(Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return UserItem.fromJson(response.data["results"]);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail")
                .toString());
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static ProductResult handleProductResult(Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return ProductResult.fromJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail")
                .toString());
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static ProductCategoryResult handleProductCategoryResult(
      Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return ProductCategoryResult.fromJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail")
                .toString());
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static ProductBrandResult handleProductBrandResult(
      Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return ProductBrandResult.fromJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail")
                .toString());
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static OrderResult handleOrderResult(Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return OrderResult.fromJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail")
                .toString());
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static OrderHistoryItemResult handleOrderHistoryResult(
      Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return OrderHistoryItemResult.fromJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail")
                .toString());
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static OrderChargeResult handleOrderChargesResult(
      Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return OrderChargeResult.fromJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail")
                .toString());
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static UserResult handleUsersResult(Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return UserResult.fromJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail")
                .toString());
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }

  static NotificationResult handleNotificationsResult(
      Response<dynamic> response) {
    try {
      String code =
          ReponseDataParser.getJsonKey(response.data, "response_code");
      if (code == "100") {
        return NotificationResult.fromJson(response.data);
      } else {
        throw ApiException(
            code: int.parse(code),
            message: ReponseDataParser.getJsonKey(response.data, "detail")
                .toString());
      }
    } on DioException catch (e) {
      throw ApiException(
          code: e.response?.statusCode ?? 0,
          message: e.response?.statusMessage ?? "");
    }
  }
}
