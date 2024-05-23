import 'package:jaanor/api/reponse_data_parser.dart';

class ProductCategoryItem {
  String id;
  String? name;

  ProductCategoryItem({
    required this.id,
    required this.name,
  });

  // factory method which helps to create instance of same class
  factory ProductCategoryItem.fromJson(dynamic map) => ProductCategoryItem(
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        name: ReponseDataParser.getJsonKey(map, "name"),
      );

  // factory method which helps to create instance of same class
  static List<ProductCategoryItem> toListJson(dynamic map) {
    return (map as List)
        .map((item) => ProductCategoryItem.fromJson(item))
        .toList();
  }
}
