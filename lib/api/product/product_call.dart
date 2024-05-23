import 'package:jaanor/model/api_request.dart';
import 'package:jaanor/model/api_result.dart';

abstract class ProductCall {
  Future<ProductBrandResult> brands(ApiRequest request);
  Future<ProductCategoryResult> categories(ApiRequest request);
  Future<ProductResult> products(ApiRequest request);
}
