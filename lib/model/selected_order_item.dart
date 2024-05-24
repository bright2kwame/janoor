import 'package:jaanor/model/product_item.dart';
import 'package:jaanor/model/product_variant_item.dart';

class SelectedOrderItem {
  ProductItem product;
  ProductVariantItem variant;
  double quantity;

  SelectedOrderItem({
    required this.product,
    required this.variant,
    required this.quantity,
  });

  @override
  String toString() {
    return "${variant.id}:$quantity:${variant.pricePerItem}:${double.parse(variant.pricePerItem!) * quantity}"
        .trim();
  }
}
