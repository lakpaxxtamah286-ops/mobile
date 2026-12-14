import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobileapp/model/product_model.dart';
import 'package:mobileapp/repository/product_repo.dart';

class ProductRepoImpl implements ProductRepo {
  final firestore = FirebaseFirestore.instance;

  @override
  Future<void> addProduct(String id, ProductModel model) async {
    return await firestore.collection("products").doc(id).set(model.toMap());
  }

  @override
  Future<void> deleteProduct(String id) async {
    return await firestore.collection("products").doc(id).delete();
  }

  @override
  Future<void> updateProduct(String id, ProductModel model) async {
    return await firestore.collection("products").doc(id).update(model.toMap());
  }

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final product = await firestore.collection("products").get();

    final List<ProductModel> allProducts = [];

    for (int i = 0; i < product.docs.length; i++) {
      allProducts.add(ProductModel.fromMap(product.docs[i].data()));
    }
    return allProducts;
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    final product = await firestore.collection("products").doc(id).get();

    final data = product.data();

    if (data == null) {
      throw Exception("Unable to fetch data");
    }
    return ProductModel.fromMap(data);
  }
}