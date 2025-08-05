import 'product.dart';

class ScanHistory {
  final String id;
  final Product product;
  final DateTime scanDate;
  final String scanType; // 'barcode' ou 'photo'
  final bool isFavorite;

  ScanHistory({
    required this.id,
    required this.product,
    required this.scanDate,
    required this.scanType,
    this.isFavorite = false,
  });

  ScanHistory copyWith({
    String? id,
    Product? product,
    DateTime? scanDate,
    String? scanType,
    bool? isFavorite,
  }) {
    return ScanHistory(
      id: id ?? this.id,
      product: product ?? this.product,
      scanDate: scanDate ?? this.scanDate,
      scanType: scanType ?? this.scanType,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product': product.toJson(),
      'scanDate': scanDate.toIso8601String(),
      'scanType': scanType,
      'isFavorite': isFavorite,
    };
  }

  factory ScanHistory.fromJson(Map<String, dynamic> json) {
    return ScanHistory(
      id: json['id'],
      product: Product.fromJson(json['product']),
      scanDate: DateTime.parse(json['scanDate']),
      scanType: json['scanType'],
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}
