import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/api_result.dart';
import 'package:jaanor/model/detail_item.dart';
import 'package:jaanor/model/user_item.dart';

abstract class AuthCall {
  Future<UserItem> signUp(ApiRequest request);
  Future<UserItem> signIn(ApiRequest request);
  Future<UserItem> verifyAccount(ApiRequest request);
  Future<DetailItem> resendCode(ApiRequest request);
  Future<DetailItem> changePassword(ApiRequest request);
  Future<DetailItem> initResetPassword(ApiRequest request);
  Future<DetailItem> resetPassword(ApiRequest request);
  Future<UserItem> updateUser(ApiRequest request);
  Future<UserItem> getUser(ApiRequest request);
  Future<DetailItem> uploadFile(ApiRequest request);
  Future<DetailItem> uploadAvatar(ApiRequest request);
  Future<DetailItem> validateReferralCode(ApiRequest request);
  Future<UserResult> myReferrals(ApiRequest request);
  Future<NotificationResult> notifications(ApiRequest request);
}
