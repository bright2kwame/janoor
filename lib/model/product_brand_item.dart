import 'package:jaanor/api/reponse_data_parser.dart';

class ProductBrandItem {
  String id;
  String? name;

  ProductBrandItem({
    required this.id,
    required this.name,
  });

  // factory method which helps to create instance of same class
  factory ProductBrandItem.fromJson(dynamic map) => ProductBrandItem(
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        name: ReponseDataParser.getJsonKey(map, "name"),
      );

  // factory method which helps to create instance of same class
  static List<ProductBrandItem> toListJson(dynamic map) {
    return (map as List)
        .map((item) => ProductBrandItem.fromJson(item))
        .toList();
  }
}
