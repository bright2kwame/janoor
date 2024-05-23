import 'package:jaanor/api/reponse_data_parser.dart';
import 'package:jaanor/model/product_brand_item.dart';
import 'package:jaanor/model/product_category_item.dart';
import 'package:jaanor/model/product_variant_item.dart';

class ProductItem {
  String id;
  String? name;
  String? description;
  String? imageUrl;
  ProductBrandItem brand;
  ProductCategoryItem category;
  List<ProductVariantItem>? variants;

  ProductItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.brand,
    required this.category,
    required this.variants,
    this.description,
  });

  // factory method which helps to create instance of same class
  factory ProductItem.fromJson(dynamic map) => ProductItem(
      id: ReponseDataParser.getJsonKey(map, "id").toString(),
      name: ReponseDataParser.getJsonKey(map, "name"),
      description: ReponseDataParser.getJsonKey(map, "name"),
      imageUrl: ReponseDataParser.getJsonKey(map, "image_url"),
      brand: ProductBrandItem.fromJson(map["brand"]),
      variants: ProductVariantItem.toListJson(map["variants"]),
      category: ProductCategoryItem.fromJson(map["category"]));

  // factory method which helps to create instance of same class
  static List<ProductItem> toListJson(dynamic map) {
    return (map as List).map((item) => ProductItem.fromJson(item)).toList();
  }
}
