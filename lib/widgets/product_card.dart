import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/product.dart';
import '../utils/constants.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool showAlternatives;

  const ProductCard({
    super.key,
    required this.product,
    this.showAlternatives = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image and Basic Info
          Row(
            children: [
              // Product Image
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppSizes.radiusMedium),
                ),
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: product.imageUrl != null
                      ? CachedNetworkImage(
                          imageUrl: product.imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppColors.background,
                            child: const Icon(
                              Icons.image,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: AppColors.background,
                            child: const Icon(
                              Icons.broken_image,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        )
                      : Container(
                          color: AppColors.background,
                          child: const Icon(
                            Icons.image,
                            color: AppColors.textSecondary,
                          ),
                        ),
                ),
              ),

              // Product Info
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingMedium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name ?? 'Nom inconnu',
                        style: AppTextStyles.heading3,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (product.brand != null) ...[
                        const SizedBox(height: AppSizes.paddingSmall),
                        Text(
                          product.brand!,
                          style: AppTextStyles.body2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      const SizedBox(height: AppSizes.paddingMedium),
                      Row(
                        children: [
                          if (product.nutriscoreGrade != null)
                            _NutriScoreBadge(grade: product.nutriscoreGrade!),
                          const SizedBox(width: AppSizes.paddingSmall),
                          if (product.novaGroup != null)
                            _NovaBadge(group: product.novaGroup!),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Health Status
          if (product.isHealthy != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMedium,
                vertical: AppSizes.paddingSmall,
              ),
              decoration: BoxDecoration(
                color: product.isHealthy!
                    ? AppColors.success.withOpacity(0.1)
                    : AppColors.warning.withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(AppSizes.radiusMedium),
                  bottomRight: Radius.circular(AppSizes.radiusMedium),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    product.isHealthy! ? Icons.check_circle : Icons.warning,
                    color: product.isHealthy!
                        ? AppColors.success
                        : AppColors.warning,
                    size: 16,
                  ),
                  const SizedBox(width: AppSizes.paddingSmall),
                  Expanded(
                    child: Text(
                      product.isHealthy!
                          ? 'Bon choix nutritionnel'
                          : 'À consommer avec modération',
                      style: AppTextStyles.caption.copyWith(
                        color: product.isHealthy!
                            ? AppColors.success
                            : AppColors.warning,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _NutriScoreBadge extends StatelessWidget {
  final String grade;

  const _NutriScoreBadge({required this.grade});

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;

    switch (grade.toLowerCase()) {
      case 'a':
        color = AppColors.nutriscoreA;
        text = 'A';
        break;
      case 'b':
        color = AppColors.nutriscoreB;
        text = 'B';
        break;
      case 'c':
        color = AppColors.nutriscoreC;
        text = 'C';
        break;
      case 'd':
        color = AppColors.nutriscoreD;
        text = 'D';
        break;
      case 'e':
        color = AppColors.nutriscoreE;
        text = 'E';
        break;
      default:
        color = AppColors.textSecondary;
        text = '?';
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingSmall,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
      ),
      child: Text(
        text,
        style: AppTextStyles.caption.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _NovaBadge extends StatelessWidget {
  final String group;

  const _NovaBadge({required this.group});

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;

    switch (group) {
      case '1':
        color = AppColors.success;
        text = 'NOVA 1';
        break;
      case '2':
        color = AppColors.warning;
        text = 'NOVA 2';
        break;
      case '3':
        color = AppColors.error;
        text = 'NOVA 3';
        break;
      case '4':
        color = AppColors.error;
        text = 'NOVA 4';
        break;
      default:
        color = AppColors.textSecondary;
        text = 'NOVA ?';
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingSmall,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: AppTextStyles.caption.copyWith(
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
