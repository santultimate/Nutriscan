import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF4CAF50);
  static const Color primaryDark = Color(0xFF388E3C);
  static const Color primaryLight = Color(0xFF81C784);
  static const Color accent = Color(0xFFFF9800);
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color border = Color(0xFFE0E0E0);

  // Méthodes pour remplacer withOpacity
  static Color primaryWithOpacity(double opacity) {
    return Color.fromRGBO(76, 175, 80, opacity);
  }

  static Color accentWithOpacity(double opacity) {
    return Color.fromRGBO(255, 152, 0, opacity);
  }

  static Color successWithOpacity(double opacity) {
    return Color.fromRGBO(76, 175, 80, opacity);
  }

  static Color errorWithOpacity(double opacity) {
    return Color.fromRGBO(211, 47, 47, opacity);
  }

  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);

  // NutriScore colors
  static const Color nutriscoreA = Color(0xFF038141);
  static const Color nutriscoreB = Color(0xFF85BB2F);
  static const Color nutriscoreC = Color(0xFFFECB02);
  static const Color nutriscoreD = Color(0xFFEF8200);
  static const Color nutriscoreE = Color(0xFFE63E11);
}

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    fontFamily: 'Poppins',
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    fontFamily: 'Poppins',
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    fontFamily: 'Poppins',
  );

  static const TextStyle body1 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    fontFamily: 'Poppins',
  );

  static const TextStyle body2 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    fontFamily: 'Poppins',
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    fontFamily: 'Poppins',
  );
}

class AppSizes {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
}

class AppStrings {
  static const String appName = 'NutriScan';
  static const String appTagline = 'Scanner nutritionnel intelligent';
  static const String scanBarcode = 'Scanner un code-barres';
  static const String searchProduct = 'Rechercher un produit';
  static const String takePhoto = 'Prendre une photo';
  static const String productNotFound = 'Produit non trouvé';
  static const String errorOccurred = 'Une erreur est survenue';
  static const String tryAgain = 'Réessayer';
  static const String cancel = 'Annuler';
  static const String ok = 'OK';
  static const String loading = 'Chargement...';
  static const String noData = 'Aucune donnée disponible';

  // Product details
  static const String nutritionFacts = 'Valeurs nutritionnelles';
  static const String allergens = 'Allergènes';
  static const String additives = 'Additifs';
  static const String ingredients = 'Ingrédients';
  static const String healthTips = 'Conseils santé';
  static const String alternatives = 'Alternatives plus saines';
  static const String per100g = 'pour 100g';
  static const String energy = 'Énergie';
  static const String proteins = 'Protéines';
  static const String carbohydrates = 'Glucides';
  static const String fat = 'Lipides';
  static const String fiber = 'Fibres';
  static const String salt = 'Sel';
  static const String sugar = 'Sucres';

  // NutriScore
  static const String nutriscoreA = 'A - Excellent';
  static const String nutriscoreB = 'B - Bon';
  static const String nutriscoreC = 'C - Moyen';
  static const String nutriscoreD = 'D - Mauvais';
  static const String nutriscoreE = 'E - Très mauvais';

  // NOVA
  static const String nova1 = 'NOVA 1 - Peu transformé';
  static const String nova2 = 'NOVA 2 - Transformé';
  static const String nova3 = 'NOVA 3 - Ultra-transformé';
  static const String nova4 = 'NOVA 4 - Ultra-transformé';
}

// Logo officiel de l'application
class AppLogo {
  static const String officialLogo = 'assets/icons/logo3nutri.jpg';
  static const String officialLogoName = 'Logo 3 Nutri';
  static const String officialLogoDescription = 'Style minimaliste et épuré';
}
