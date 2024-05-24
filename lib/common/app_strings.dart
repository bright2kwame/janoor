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
  String get productsUrl => "products/filter_products/";
  String get categoryUrl => "products/filter_categories/";
  String get brandsUrl => "products/filter_brands/";
  String get ordersUrl => "orders/filter_orders/";
  String get orderHistoryUrl => "orders/filter_order_history/";
  String get orderChargesUrl => "orders/get_service_charges/";
  String get orderCreateUrl => "orders/create_order/";
}
