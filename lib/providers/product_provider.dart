import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider with ChangeNotifier {
  Product? _currentProduct;
  List<Product> _searchResults = [];
  List<Product> _alternatives = [];
  bool _isLoading = false;
  String? _error;

  Product? get currentProduct => _currentProduct;
  List<Product> get searchResults => _searchResults;
  List<Product> get alternatives => _alternatives;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void setError(String? error) {
    _error = error;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> scanBarcode(String barcode) async {
    setLoading(true);
    setError(null);

    try {
      final product = await ApiService.getProductByBarcode(barcode);

      if (product != null) {
        _currentProduct = product;

        // Get alternatives if product is not healthy
        if (product.isHealthy == false && product.category != null) {
          _alternatives = await ApiService.getHealthyAlternatives(
            product.category!,
          );
        } else {
          _alternatives = [];
        }
      } else {
        setError('Produit non trouvé dans la base de données');
      }
    } catch (e) {
      setError('Erreur lors du scan: $e');
    }

    setLoading(false);
  }

  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    setLoading(true);
    setError(null);

    try {
      _searchResults = await ApiService.searchProducts(query);
    } catch (e) {
      setError('Erreur lors de la recherche: $e');
    }

    setLoading(false);
  }

  void selectProduct(Product product) {
    _currentProduct = product;
    _searchResults = [];
    // Ajouter à l'historique
    _addToHistory(product, 'search');
    notifyListeners();
  }

  void clearCurrentProduct() {
    _currentProduct = null;
    _alternatives = [];
    _error = null;
    notifyListeners();
  }

  void clearSearchResults() {
    _searchResults = [];
    notifyListeners();
  }

  // Méthode privée pour ajouter à l'historique
  void _addToHistory(Product product, String scanType) {
    // Cette méthode sera implémentée plus tard avec l'intégration complète
    // Pour l'instant, on laisse un commentaire
    debugPrint('Ajout à l\'historique: ${product.name} ($scanType)');
  }
}
