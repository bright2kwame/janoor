class AppStrings {
  String appName = "Jaanor";
  String dharmaGothicC = "DharmaGothicC";
  String dharmaGothicE = "DharmaGothicE";
  String dharmaGothicM = "DharmaGothicM";

  String getBaseUrl() {
    return "https://apidev.hanfie.com/api/v1.0/mobile/";
  }

  String get filterTransactionsUrl => "transactions/filter_my_transactions/";
  String get filterBookingsUrl => "properties/filter_my_bookings/";
  String get filterPropertiesUrl => "properties/filter_properties/";
  String get removeFromWishlistUrl => "users/remove_property_from_wishlist/";
  String get addToWishlistUrl => "users/add_to_wishlist/";
  String get filterWishlistUrl => "users/filter_wishlist/";
  String get filterCategoryUrl => "properties/filter_categories/";
  String get sendVerificationOtpUrl =>
      "users/send_phone_number_verification_otp/";
  String get verifyPhoneNumberUrl => "users/verify_phone_number/";
}
