import 'package:jaanor/api/reponse_data_parser.dart';

class NotificationItem {
  String id;
  String title;
  String message;
  String elpasedTime;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.elpasedTime,
  });

  // factory method which helps to create instance of same class
  factory NotificationItem.fromJson(dynamic map) => NotificationItem(
      id: ReponseDataParser.getJsonKey(map, "id").toString(),
      title: ReponseDataParser.getJsonKey(map, "title").toString(),
      elpasedTime: ReponseDataParser.getJsonKey(map, "elpased_time").toString(),
      message: ReponseDataParser.getJsonKey(map, "id").toString());

  // factory method which helps to create instance of same class
  static List<NotificationItem> toListJson(dynamic map) {
    return (map as List)
        .map((item) => NotificationItem.fromJson(item))
        .toList();
  }
}
