class AppStrings {
  String appName = "Jaanor";
  String dharmaGothicC = "DharmaGothicC";
  String dharmaGothicE = "DharmaGothicE";
  String dharmaGothicM = "DharmaGothicM";

  String getBaseUrl() {
    return "https://jaanor-api.onrender.com/api/v1.0/mobile/";
  }

  String get userLoginUrl => "users/login/";
  String get userRegisterUrl => "users/sign_up/";
  String get validateOtpUrl => "users/validate_otp/";
  String get resendOTPUrl => "users/resend_otp/";
  String get initResetUserPasswordUrl => "users/reset_password/";
  String get resetUserPasswordUrl => "users/forgot_password/";
  String get changeUserPasswordUrl => "users/change_password/";
  String get userProfileUrl => "users/me/";
  String get userFCMTokenUpdateUrl => "users/update_notification_token/";
  String get userProfilePhotoUrl => "users/update_profile_picture/";
}
