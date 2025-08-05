import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/scan_history.dart';
import '../models/product.dart';

class HistoryProvider extends ChangeNotifier {
  List<ScanHistory> _scanHistory = [];
  List<ScanHistory> _favorites = [];

  List<ScanHistory> get scanHistory => _scanHistory;
  List<ScanHistory> get favorites => _favorites;

  HistoryProvider() {
    _loadHistory();
  }

  // Ajouter un scan à l'historique
  Future<void> addToHistory(Product product, String scanType) async {
    final history = ScanHistory(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      product: product,
      scanDate: DateTime.now(),
      scanType: scanType,
    );

    _scanHistory.insert(0, history);
    await _saveHistory();
    notifyListeners();
  }

  // Ajouter/retirer des favoris
  Future<void> toggleFavorite(String historyId) async {
    final historyIndex = _scanHistory.indexWhere((h) => h.id == historyId);
    if (historyIndex != -1) {
      final history = _scanHistory[historyIndex];
      final updatedHistory = history.copyWith(isFavorite: !history.isFavorite);
      _scanHistory[historyIndex] = updatedHistory;

      // Mettre à jour la liste des favoris
      if (updatedHistory.isFavorite) {
        _favorites.add(updatedHistory);
      } else {
        _favorites.removeWhere((f) => f.id == historyId);
      }

      await _saveHistory();
      notifyListeners();
    }
  }

  // Supprimer de l'historique
  Future<void> removeFromHistory(String historyId) async {
    _scanHistory.removeWhere((h) => h.id == historyId);
    _favorites.removeWhere((f) => f.id == historyId);
    await _saveHistory();
    notifyListeners();
  }

  // Vider l'historique
  Future<void> clearHistory() async {
    _scanHistory.clear();
    _favorites.clear();
    await _saveHistory();
    notifyListeners();
  }

  // Charger l'historique depuis le stockage local
  Future<void> _loadHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final historyJson = prefs.getStringList('scan_history') ?? [];

      _scanHistory = historyJson
          .map((json) => ScanHistory.fromJson(jsonDecode(json)))
          .toList();

      _favorites = _scanHistory.where((h) => h.isFavorite).toList();
      notifyListeners();
    } catch (e) {
      debugPrint('Erreur lors du chargement de l\'historique: $e');
    }
  }

  // Sauvegarder l'historique dans le stockage local
  Future<void> _saveHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final historyJson = _scanHistory
          .map((history) => jsonEncode(history.toJson()))
          .toList();

      await prefs.setStringList('scan_history', historyJson);
    } catch (e) {
      debugPrint('Erreur lors de la sauvegarde de l\'historique: $e');
    }
  }

  // Obtenir les statistiques
  Map<String, dynamic> getStatistics() {
    final totalScans = _scanHistory.length;
    final totalFavorites = _favorites.length;
    final barcodeScans = _scanHistory
        .where((h) => h.scanType == 'barcode')
        .length;
    final photoScans = _scanHistory.where((h) => h.scanType == 'photo').length;

    // Calculer le score de santé moyen
    double averageHealthScore = 0;
    if (_scanHistory.isNotEmpty) {
      final healthyProducts = _scanHistory
          .where((h) => h.product.isHealthy == true)
          .length;
      averageHealthScore = (healthyProducts / totalScans) * 100;
    }

    return {
      'totalScans': totalScans,
      'totalFavorites': totalFavorites,
      'barcodeScans': barcodeScans,
      'photoScans': photoScans,
      'averageHealthScore': averageHealthScore,
    };
  }

  // Rechercher dans l'historique
  List<ScanHistory> searchHistory(String query) {
    if (query.isEmpty) return _scanHistory;

    return _scanHistory.where((history) {
      final product = history.product;
      return product.name?.toLowerCase().contains(query.toLowerCase()) ==
              true ||
          product.brand?.toLowerCase().contains(query.toLowerCase()) == true ||
          product.barcode?.contains(query) == true;
    }).toList();
  }
}
