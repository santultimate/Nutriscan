class Product {
  final String? barcode;
  final String? name;
  final String? brand;
  final String? imageUrl;
  final String? nutriscoreGrade;
  final String? novaGroup;
  final List<String>? allergens;
  final List<String>? additives;
  final NutritionFacts? nutritionFacts;
  final List<String>? ingredients;
  final String? category;
  final bool? isHealthy;
  final List<String>? healthTips;
  final List<String>? alternatives;

  Product({
    this.barcode,
    this.name,
    this.brand,
    this.imageUrl,
    this.nutriscoreGrade,
    this.novaGroup,
    this.allergens,
    this.additives,
    this.nutritionFacts,
    this.ingredients,
    this.category,
    this.isHealthy,
    this.healthTips,
    this.alternatives,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      barcode: json['code'],
      name: json['product']?['product_name'],
      brand: json['product']?['brands'],
      imageUrl: json['product']?['image_url'],
      nutriscoreGrade: json['product']?['nutriscore_grade'],
      novaGroup: json['product']?['nova_group'],
      allergens: _parseAllergens(json['product']?['allergens_tags']),
      additives: _parseAdditives(json['product']?['additives_tags']),
      nutritionFacts: NutritionFacts.fromJson(json['product']?['nutriments']),
      ingredients: _parseIngredients(json['product']?['ingredients_text']),
      category: json['product']?['categories_tags']?.first,
      isHealthy: _determineHealthStatus(json['product']),
      healthTips: _generateHealthTips(json['product']),
      alternatives: _generateAlternatives(json['product']),
    );
  }

  static List<String>? _parseAllergens(List<dynamic>? allergensTags) {
    if (allergensTags == null) return null;
    return allergensTags
        .map((tag) => tag.toString().replaceAll('en:', ''))
        .toList();
  }

  static List<String>? _parseAdditives(List<dynamic>? additivesTags) {
    if (additivesTags == null) return null;
    return additivesTags
        .map((tag) => tag.toString().replaceAll('en:', ''))
        .toList();
  }

  static List<String>? _parseIngredients(String? ingredientsText) {
    if (ingredientsText == null) return null;
    return ingredientsText.split(',').map((e) => e.trim()).toList();
  }

  static bool? _determineHealthStatus(Map<String, dynamic>? product) {
    if (product == null) return null;

    String? nutriscore = product['nutriscore_grade'];
    String? nova = product['nova_group'];

    if (nutriscore == 'a' || nutriscore == 'b') return true;
    if (nutriscore == 'd' || nutriscore == 'e') return false;
    if (nova == '1') return true;
    if (nova == '4') return false;

    return null;
  }

  static List<String>? _generateHealthTips(Map<String, dynamic>? product) {
    List<String> tips = [];

    if (product == null) return tips;

    String? nutriscore = product['nutriscore_grade'];
    String? nova = product['nova_group'];

    if (nutriscore == 'a' || nutriscore == 'b') {
      tips.add('Excellent choix nutritionnel !');
    } else if (nutriscore == 'c') {
      tips.add('Consommez avec modération');
    } else if (nutriscore == 'd' || nutriscore == 'e') {
      tips.add('À éviter ou consommer occasionnellement');
    }

    if (nova == '1') {
      tips.add('Produit peu transformé');
    } else if (nova == '4') {
      tips.add(
        'Produit ultra-transformé - privilégiez les alternatives naturelles',
      );
    }

    return tips;
  }

  static List<String>? _generateAlternatives(Map<String, dynamic>? product) {
    // This would typically come from a database of healthy alternatives
    return [
      'Produits bio équivalents',
      'Versions sans additifs',
      'Alternatives locales',
    ];
  }

  Map<String, dynamic> toJson() {
    return {
      'barcode': barcode,
      'name': name,
      'brand': brand,
      'imageUrl': imageUrl,
      'nutriscoreGrade': nutriscoreGrade,
      'novaGroup': novaGroup,
      'allergens': allergens,
      'additives': additives,
      'nutritionFacts': {
        'energy': nutritionFacts?.energy,
        'proteins': nutritionFacts?.proteins,
        'carbohydrates': nutritionFacts?.carbohydrates,
        'fat': nutritionFacts?.fat,
        'fiber': nutritionFacts?.fiber,
        'salt': nutritionFacts?.salt,
        'sugar': nutritionFacts?.sugar,
      },
      'ingredients': ingredients,
      'category': category,
      'isHealthy': isHealthy,
      'healthTips': healthTips,
      'alternatives': alternatives,
    };
  }
}

class NutritionFacts {
  final double? energy;
  final double? proteins;
  final double? carbohydrates;
  final double? fat;
  final double? fiber;
  final double? salt;
  final double? sugar;

  NutritionFacts({
    this.energy,
    this.proteins,
    this.carbohydrates,
    this.fat,
    this.fiber,
    this.salt,
    this.sugar,
  });

  factory NutritionFacts.fromJson(Map<String, dynamic>? json) {
    if (json == null) return NutritionFacts();

    return NutritionFacts(
      energy: _parseDouble(json['energy-kcal_100g']),
      proteins: _parseDouble(json['proteins_100g']),
      carbohydrates: _parseDouble(json['carbohydrates_100g']),
      fat: _parseDouble(json['fat_100g']),
      fiber: _parseDouble(json['fiber_100g']),
      salt: _parseDouble(json['salt_100g']),
      sugar: _parseDouble(json['sugars_100g']),
    );
  }

  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      try {
        return double.parse(value);
      } catch (e) {
        return null;
      }
    }
    return null;
  }
}
