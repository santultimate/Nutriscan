import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/product.dart';
import '../utils/constants.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // App Bar with Product Image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                product.name ?? 'Produit',
                style: AppTextStyles.heading2.copyWith(color: Colors.white),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  product.imageUrl != null
                      ? CachedNetworkImage(
                          imageUrl: product.imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppColors.background,
                            child: const Icon(
                              Icons.image,
                              color: AppColors.textSecondary,
                              size: 80,
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: AppColors.background,
                            child: const Icon(
                              Icons.broken_image,
                              color: AppColors.textSecondary,
                              size: 80,
                            ),
                          ),
                        )
                      : Container(
                          color: AppColors.background,
                          child: const Icon(
                            Icons.image,
                            color: AppColors.textSecondary,
                            size: 80,
                          ),
                        ),
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Product Information
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.paddingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Basic Info
                  _buildSection(
                    title: 'Informations générales',
                    child: Column(
                      children: [
                        if (product.brand != null)
                          _buildInfoRow('Marque', product.brand!),
                        if (product.barcode != null)
                          _buildInfoRow('Code-barres', product.barcode!),
                        if (product.category != null)
                          _buildInfoRow('Catégorie', product.category!),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSizes.paddingLarge),

                  // Nutrition Score
                  if (product.nutriscoreGrade != null ||
                      product.novaGroup != null)
                    _buildSection(
                      title: 'Scores nutritionnels',
                      child: Row(
                        children: [
                          if (product.nutriscoreGrade != null) ...[
                            Expanded(
                              child: _buildScoreCard(
                                title: 'Nutri-Score',
                                value: product.nutriscoreGrade!,
                                color: _getNutriScoreColor(
                                  product.nutriscoreGrade!,
                                ),
                                description: _getNutriScoreDescription(
                                  product.nutriscoreGrade!,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSizes.paddingMedium),
                          ],
                          if (product.novaGroup != null)
                            Expanded(
                              child: _buildScoreCard(
                                title: 'NOVA',
                                value: 'NOVA ${product.novaGroup}',
                                color: _getNovaColor(product.novaGroup!),
                                description: _getNovaDescription(
                                  product.novaGroup!,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                  const SizedBox(height: AppSizes.paddingLarge),

                  // Nutrition Facts
                  if (product.nutritionFacts != null)
                    _buildSection(
                      title: AppStrings.nutritionFacts,
                      child: Column(
                        children: [
                          _buildNutritionChart(),
                          const SizedBox(height: AppSizes.paddingMedium),
                          _buildNutritionTable(),
                        ],
                      ),
                    ),

                  const SizedBox(height: AppSizes.paddingLarge),

                  // Allergens
                  if (product.allergens != null &&
                      product.allergens!.isNotEmpty)
                    _buildSection(
                      title: AppStrings.allergens,
                      child: _buildTagList(product.allergens!),
                    ),

                  const SizedBox(height: AppSizes.paddingLarge),

                  // Additives
                  if (product.additives != null &&
                      product.additives!.isNotEmpty)
                    _buildSection(
                      title: AppStrings.additives,
                      child: _buildTagList(product.additives!),
                    ),

                  const SizedBox(height: AppSizes.paddingLarge),

                  // Ingredients
                  if (product.ingredients != null &&
                      product.ingredients!.isNotEmpty)
                    _buildSection(
                      title: AppStrings.ingredients,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: product.ingredients!.map((ingredient) {
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSizes.paddingSmall,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '• ',
                                  style: TextStyle(fontSize: 16),
                                ),
                                Expanded(
                                  child: Text(
                                    ingredient,
                                    style: AppTextStyles.body2,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                  const SizedBox(height: AppSizes.paddingLarge),

                  // Health Tips
                  if (product.healthTips != null &&
                      product.healthTips!.isNotEmpty)
                    _buildSection(
                      title: AppStrings.healthTips,
                      child: Column(
                        children: product.healthTips!.map((tip) {
                          return Container(
                            margin: const EdgeInsets.only(
                              bottom: AppSizes.paddingSmall,
                            ),
                            padding: const EdgeInsets.all(
                              AppSizes.paddingMedium,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                AppSizes.radiusMedium,
                              ),
                              border: Border.all(
                                color: AppColors.primary.withOpacity(0.3),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.lightbulb_outline,
                                  color: AppColors.primary,
                                  size: 20,
                                ),
                                const SizedBox(width: AppSizes.paddingSmall),
                                Expanded(
                                  child: Text(tip, style: AppTextStyles.body2),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                  const SizedBox(height: AppSizes.paddingLarge),

                  // Alternatives
                  if (product.alternatives != null &&
                      product.alternatives!.isNotEmpty)
                    _buildSection(
                      title: AppStrings.alternatives,
                      child: Column(
                        children: product.alternatives!.map((alternative) {
                          return Container(
                            margin: const EdgeInsets.only(
                              bottom: AppSizes.paddingSmall,
                            ),
                            padding: const EdgeInsets.all(
                              AppSizes.paddingMedium,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.success.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                AppSizes.radiusMedium,
                              ),
                              border: Border.all(
                                color: AppColors.success.withOpacity(0.3),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.recommend,
                                  color: AppColors.success,
                                  size: 20,
                                ),
                                const SizedBox(width: AppSizes.paddingSmall),
                                Expanded(
                                  child: Text(
                                    alternative,
                                    style: AppTextStyles.body2,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                  const SizedBox(height: AppSizes.paddingLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.heading3),
          const SizedBox(height: AppSizes.paddingMedium),
          child,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.paddingSmall),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: AppTextStyles.body2.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(child: Text(value, style: AppTextStyles.body2)),
        ],
      ),
    );
  }

  Widget _buildScoreCard({
    required String title,
    required String value,
    required Color color,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMedium),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: AppSizes.paddingSmall),
          Text(
            value,
            style: AppTextStyles.heading2.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSizes.paddingSmall),
          Text(
            description,
            style: AppTextStyles.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionChart() {
    final facts = product.nutritionFacts!;
    final data = [
      facts.proteins ?? 0,
      facts.carbohydrates ?? 0,
      facts.fat ?? 0,
      facts.fiber ?? 0,
    ];

    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sections: [
            PieChartSectionData(
              value: data[0],
              title: 'Protéines\n${data[0].toStringAsFixed(1)}g',
              color: AppColors.primary,
              radius: 60,
              titleStyle: AppTextStyles.caption.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            PieChartSectionData(
              value: data[1],
              title: 'Glucides\n${data[1].toStringAsFixed(1)}g',
              color: AppColors.accent,
              radius: 60,
              titleStyle: AppTextStyles.caption.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            PieChartSectionData(
              value: data[2],
              title: 'Lipides\n${data[2].toStringAsFixed(1)}g',
              color: AppColors.warning,
              radius: 60,
              titleStyle: AppTextStyles.caption.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            PieChartSectionData(
              value: data[3],
              title: 'Fibres\n${data[3].toStringAsFixed(1)}g',
              color: AppColors.success,
              radius: 60,
              titleStyle: AppTextStyles.caption.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
          centerSpaceRadius: 40,
        ),
      ),
    );
  }

  Widget _buildNutritionTable() {
    final facts = product.nutritionFacts!;
    return Column(
      children: [
        if (facts.energy != null)
          _buildNutritionRow(
            'Énergie',
            '${facts.energy!.toStringAsFixed(0)} kcal',
          ),
        if (facts.proteins != null)
          _buildNutritionRow(
            'Protéines',
            '${facts.proteins!.toStringAsFixed(1)} g',
          ),
        if (facts.carbohydrates != null)
          _buildNutritionRow(
            'Glucides',
            '${facts.carbohydrates!.toStringAsFixed(1)} g',
          ),
        if (facts.fat != null)
          _buildNutritionRow('Lipides', '${facts.fat!.toStringAsFixed(1)} g'),
        if (facts.fiber != null)
          _buildNutritionRow('Fibres', '${facts.fiber!.toStringAsFixed(1)} g'),
        if (facts.salt != null)
          _buildNutritionRow('Sel', '${facts.salt!.toStringAsFixed(2)} g'),
        if (facts.sugar != null)
          _buildNutritionRow('Sucres', '${facts.sugar!.toStringAsFixed(1)} g'),
      ],
    );
  }

  Widget _buildNutritionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.body2),
          Text(
            value,
            style: AppTextStyles.body2.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildTagList(List<String> tags) {
    return Wrap(
      spacing: AppSizes.paddingSmall,
      runSpacing: AppSizes.paddingSmall,
      children: tags.map((tag) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.paddingMedium,
            vertical: AppSizes.paddingSmall,
          ),
          decoration: BoxDecoration(
            color: AppColors.error.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
            border: Border.all(color: AppColors.error.withOpacity(0.3)),
          ),
          child: Text(
            tag,
            style: AppTextStyles.caption.copyWith(color: AppColors.error),
          ),
        );
      }).toList(),
    );
  }

  Color _getNutriScoreColor(String grade) {
    switch (grade.toLowerCase()) {
      case 'a':
        return AppColors.nutriscoreA;
      case 'b':
        return AppColors.nutriscoreB;
      case 'c':
        return AppColors.nutriscoreC;
      case 'd':
        return AppColors.nutriscoreD;
      case 'e':
        return AppColors.nutriscoreE;
      default:
        return AppColors.textSecondary;
    }
  }

  String _getNutriScoreDescription(String grade) {
    switch (grade.toLowerCase()) {
      case 'a':
        return 'Excellent';
      case 'b':
        return 'Bon';
      case 'c':
        return 'Moyen';
      case 'd':
        return 'Mauvais';
      case 'e':
        return 'Très mauvais';
      default:
        return 'Inconnu';
    }
  }

  Color _getNovaColor(String group) {
    switch (group) {
      case '1':
        return AppColors.success;
      case '2':
        return AppColors.warning;
      case '3':
        return AppColors.error;
      case '4':
        return AppColors.error;
      default:
        return AppColors.textSecondary;
    }
  }

  String _getNovaDescription(String group) {
    switch (group) {
      case '1':
        return 'Peu transformé';
      case '2':
        return 'Transformé';
      case '3':
        return 'Ultra-transformé';
      case '4':
        return 'Ultra-transformé';
      default:
        return 'Inconnu';
    }
  }
}
