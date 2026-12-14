import 'package:flutter/material.dart';
import 'package:mobileapp/model/product_model.dart';
import 'package:mobileapp/repository/product_repo.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepo _productRepo;

  ProductViewModel({required ProductRepo productRepo}) : _productRepo = productRepo;

  bool _loading = false;
  bool get laoding => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String? _error = "";
  String? get error => _error;

  setError(String? value) {
    _error = value;
    notifyListeners();
  }

  List<ProductModel> _allProducts = [];
  List<ProductModel> get allProducts => _allProducts;

  Future<bool> addProduct(String id, ProductModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _productRepo.addProduct(id, model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteProduct(String id) async {
    setLoading(true);
    setError(null);
    try {
      await _productRepo.deleteProduct(id);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> updateProduct(String id, ProductModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _productRepo.updateProduct(id, model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }
}