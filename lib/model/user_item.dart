import 'package:jaanor/api/reponse_data_parser.dart';

class UserItem {
  String id;
  String? firstName;
  String? avatar;
  String? lastName;
  String? fullName;
  String? phoneNumber;
  String? userType;
  bool? isActive;
  String? email;
  String? inviteCode;
  String? authToken;
  String? referralCount;

  UserItem({
    required this.id,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.authToken,
    this.email,
    this.avatar,
    this.userType,
    this.fullName,
    this.inviteCode,
    this.referralCount,
    this.isActive,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "first_name": firstName,
      "last_name": lastName,
      "phone_number": phoneNumber,
      "email": email,
      "avatar": avatar,
      "user_type": userType,
      "auth_token": authToken,
      "full_name": fullName,
      "invite_code": inviteCode,
      "referral_count": referralCount,
      "is_active": isActive == true ? 1 : 0,
    };
  }

  static UserItem fromMap(Map<String, dynamic> map) {
    var user = UserItem(
      id: map['id'],
      firstName: map['first_name'],
      lastName: map['last_name'],
      phoneNumber: map['phone_number'],
      authToken: map['auth_token'],
      email: map['email'],
      avatar: map['avatar'],
      fullName: map['full_name'],
      userType: map['user_type'],
      inviteCode: map['invite_code'],
      referralCount: map['referral_count'].toString(),
      isActive: map['is_active'] == 1,
    );
    return user;
  }

  // factory method which helps to create instance of same class
  factory UserItem.fromJson(dynamic map) => UserItem(
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        firstName: ReponseDataParser.getJsonKey(map, "first_name"),
        lastName: ReponseDataParser.getJsonKey(map, "last_name"),
        phoneNumber: ReponseDataParser.getJsonKey(map, "phone_number"),
        authToken: ReponseDataParser.getJsonKey(map, "auth_token"),
        email: ReponseDataParser.getJsonKey(map, "email"),
        userType: ReponseDataParser.getJsonKey(map, "user_role"),
        isActive: ReponseDataParser.getJsonKey(map, "is_account_activated"),
        fullName: ReponseDataParser.getJsonKey(map, "full_name"),
        inviteCode: ReponseDataParser.getJsonKey(map, "referral_code"),
        referralCount:
            ReponseDataParser.getJsonKey(map, "referral_count").toString(),
        avatar: ReponseDataParser.getJsonKey(map, "user_avatar_url"),
      );

  static List<UserItem> toListJson(dynamic map) {
    return (map as List).map((item) => UserItem.fromJson(item)).toList();
  }
}
