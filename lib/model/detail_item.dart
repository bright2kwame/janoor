class DetailItem {
  String? result;

  DetailItem({
    required this.result,
  });

  static DetailItem fromCustomJson(dynamic map, String key) {
    var detail = DetailItem(
      result: map[key] != null ? map[key].toString() : "",
    );
    return detail;
  }

  static DetailItem fromFileJson(dynamic map) {
    var detail = DetailItem(
      result: map['file_url'] != null
          ? map['file_url'].toString()
          : map['image_url'].toString(),
    );
    return detail;
  }
}
