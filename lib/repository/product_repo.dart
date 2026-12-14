import 'package:mobileapp/model/product_model.dart';

abstract class ProductRepo {
  Future<void> addProduct(String id, ProductModel model);
  Future<void> deleteProduct(String id);
  Future<void> updateProduct(String id, ProductModel model);
  Future<List<ProductModel>> getAllProducts();
  Future<ProductModel> getProductById(String id);
}