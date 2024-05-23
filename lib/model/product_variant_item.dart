import 'package:jaanor/api/reponse_data_parser.dart';

class ProductVariantItem {
  String id;
  String? name;
  String? currency;
  String? pricePerItem;

  ProductVariantItem({
    required this.id,
    required this.name,
    this.currency,
    required this.pricePerItem,
  });

  // factory method which helps to create instance of same class
  factory ProductVariantItem.fromJson(dynamic map) => ProductVariantItem(
        id: ReponseDataParser.getJsonKey(map, "id").toString(),
        name: ReponseDataParser.getJsonKey(map, "value"),
        pricePerItem:
            ReponseDataParser.getJsonKey(map, "unit_price").toString(),
        currency: ReponseDataParser.getJsonKey(map, "currency"),
      );

  // factory method which helps to create instance of same class
  static List<ProductVariantItem> toListJson(dynamic map) {
    return (map as List)
        .map((item) => ProductVariantItem.fromJson(item))
        .toList();
  }
}
