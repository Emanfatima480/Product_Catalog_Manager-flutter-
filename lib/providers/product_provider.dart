

import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/product_services.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _service = ProductService();

  // ── Private State ──────────────────────────────────────────
  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  // ── Public Getters ─────────────────────────────────────────
  
  List<Product> get products => List.unmodifiable(_products);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
  // isEmpty is true only when not loading AND list is empty.
  bool get isEmpty => !_isLoading && _products.isEmpty;

  // ── Helper: set loading on/off ─────────────────────────────
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // ── fetchProducts ──────────────────────────────────────────
  Future<void> fetchProducts() async {
    _setLoading(true);
    _errorMessage = null; // clear any previous error
    try {
      _products = await _service.fetchProducts();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // ── addProduct ─────────────────────────────────────────────
  
  Future<void> addProduct(Product product) async {
    try {
      final newProduct = await _service.createProduct(product);
      _products.add(newProduct);
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // ── updateProduct ──────────────────────────────────────────
  
  Future<void> updateProduct(Product product) async {
    try {
      await _service.updateProduct(product);

      final index =
          _products.indexWhere((p) => p.id == product.id);
      if (index != -1) {
        _products[index] = product;
      }
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // ── deleteProduct ──────────────────────────────────────────
  
  Future<void> deleteProduct(String id) async {
    try {
      await _service.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // ── clearError ─────────────────────────────────────────────
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
