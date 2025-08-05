import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl =
      'https://world.openfoodfacts.org/api/v0/product';

  static Future<Product?> getProductByBarcode(String barcode) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/$barcode.json'),
        headers: {
          'Content-Type': 'application/json',
          'User-Agent': 'NutriScan/1.0 (Flutter App)',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 1) {
          return Product.fromJson(data);
        } else {
          return null; // Product not found
        }
      } else {
        throw Exception('Failed to load product: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching product: $e');
      return null;
    }
  }

  static Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://world.openfoodfacts.org/cgi/search.pl?search_terms=$query&search_simple=1&action=process&json=1',
        ),
        headers: {
          'Content-Type': 'application/json',
          'User-Agent': 'NutriScan/1.0 (Flutter App)',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final products = data['products'] as List;

        return products
            .take(10) // Limit to 10 results
            .map((product) => Product.fromJson({'product': product}))
            .where((product) => product.name != null)
            .toList();
      } else {
        throw Exception('Failed to search products: ${response.statusCode}');
      }
    } catch (e) {
      print('Error searching products: $e');
      return [];
    }
  }

  static Future<List<Product>> getHealthyAlternatives(String category) async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://world.openfoodfacts.org/cgi/search.pl?categories_tags=$category&nutriscore_grade=a&json=1',
        ),
        headers: {
          'Content-Type': 'application/json',
          'User-Agent': 'NutriScan/1.0 (Flutter App)',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final products = data['products'] as List;

        return products
            .take(5) // Limit to 5 alternatives
            .map((product) => Product.fromJson({'product': product}))
            .where((product) => product.name != null)
            .toList();
      } else {
        throw Exception('Failed to get alternatives: ${response.statusCode}');
      }
    } catch (e) {
      print('Error getting alternatives: $e');
      return [];
    }
  }
}
