import 'package:dio/dio.dart';
import 'package:jaanor/api/api_exception.dart';
import 'package:jaanor/api/api_response_handler.dart';
import 'package:jaanor/api/auth/auth_call.dart';
import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/api_result.dart';
import 'package:jaanor/model/detail_item.dart';
import 'package:jaanor/model/user_item.dart';

class AuthCallImpl extends AuthCall {
  late Dio dio;

  AuthCallImpl(Dio dioIn) {
    dio = dioIn;
  }

  @override
  Future<UserItem> signIn(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleUserResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<UserItem> signUp(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleUserResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<UserItem> verifyAccount(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleUserResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<UserItem> updateUser(ApiRequest request) async {
    try {
      final response = await dio.put(request.url, data: request.data);
      return ApiResponseHandler.handleUserResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<UserItem> getUser(ApiRequest request) async {
    try {
      final response = await dio.get(request.url, data: request.data);
      return ApiResponseHandler.handleUserResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> resendCode(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleMessageResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> uploadFile(ApiRequest request) async {
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(request.data["file"]),
    });
    try {
      final response = await dio.post(request.url, data: formData);
      return ApiResponseHandler.handleFileResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> uploadAvatar(ApiRequest request) async {
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(request.data["file"]),
    });
    try {
      final response = await dio.post(request.url, data: formData);
      return ApiResponseHandler.handleFileResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> resetPassword(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleMessageResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> initResetPassword(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleMessageResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> changePassword(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleMessageResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<DetailItem> validateReferralCode(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleMessageResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<UserResult> myReferrals(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleUsersResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }

  @override
  Future<NotificationResult> notifications(ApiRequest request) async {
    try {
      final response = await dio.post(request.url, data: request.data);
      return ApiResponseHandler.handleNotificationsResult(response);
    } on DioException catch (e) {
      var detail = ReponseDataParser.getJsonKey(e.response!.data, "detail");
      throw ApiException(message: detail, code: e.hashCode);
    }
  }
}
