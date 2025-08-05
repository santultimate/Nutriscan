import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AppLogoWidget extends StatelessWidget {
  final double size;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  const AppLogoWidget({
    super.key,
    this.size = 64,
    this.backgroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius ?? BorderRadius.circular(size * 0.2),
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(size * 0.2),
        child: Image.asset(
          AppLogo.officialLogo,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppColors.primary,
              child: Icon(
                Icons.qr_code_scanner,
                color: Colors.white,
                size: size * 0.6,
              ),
            );
          },
        ),
      ),
    );
  }
}

class AppLogoWithText extends StatelessWidget {
  final double logoSize;
  final double textSize;
  final Color? textColor;
  final bool showTagline;

  const AppLogoWithText({
    super.key,
    this.logoSize = 64,
    this.textSize = 24,
    this.textColor,
    this.showTagline = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppLogoWidget(size: logoSize),
        const SizedBox(height: 8),
        Text(
          AppStrings.appName,
          style: AppTextStyles.heading1.copyWith(
            fontSize: textSize,
            color: textColor,
          ),
        ),
        if (showTagline) ...[
          const SizedBox(height: 4),
          Text(
            AppStrings.appTagline,
            style: AppTextStyles.body2.copyWith(
              color: textColor?.withOpacity(0.7) ?? AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
