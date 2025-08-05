import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';
import '../widgets/app_logo.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('À propos'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo et titre
            Center(
              child: Column(
                children: [
                  const AppLogoWidget(size: 100),
                  const SizedBox(height: AppSizes.paddingMedium),
                  Text(
                    AppStrings.appName,
                    style: AppTextStyles.heading1.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingSmall),
                  Text(
                    'Version 1.0.0',
                    style: AppTextStyles.body2.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingMedium),
                  Text(
                    AppStrings.appTagline,
                    style: AppTextStyles.body1,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSizes.paddingLarge),

            // Description
            _buildSection(
              'Description',
              'NutriScan est une application mobile intelligente qui vous aide à faire des choix alimentaires éclairés. Scannez les codes-barres de vos produits alimentaires ou prenez une photo pour obtenir instantanément des informations nutritionnelles détaillées.',
            ),

            const SizedBox(height: AppSizes.paddingMedium),

            // Fonctionnalités principales
            _buildSection(
              'Fonctionnalités principales',
              '',
              children: [
                _buildFeatureItem(
                  '📱 Scanner de codes-barres',
                  'Scan rapide et précis',
                ),
                _buildFeatureItem(
                  '📸 Scanner photo',
                  'Reconnaissance d\'image (V3)',
                ),
                _buildFeatureItem(
                  '🏆 Nutri-Score',
                  'Évaluation nutritionnelle',
                ),
                _buildFeatureItem('🔬 NOVA', 'Classification des aliments'),
                _buildFeatureItem('⚠️ Allergènes', 'Alertes personnalisées'),
                _buildFeatureItem('📊 Historique', 'Suivi de vos scans'),
                _buildFeatureItem('❤️ Favoris', 'Produits préférés'),
                _buildFeatureItem('📈 Statistiques', 'Analyses personnelles'),
              ],
            ),

            const SizedBox(height: AppSizes.paddingMedium),

            // Sources de données
            _buildSection(
              'Sources de données',
              'NutriScan utilise la base de données OpenFoodFacts, une base collaborative mondiale d\'informations nutritionnelles. Toutes les données sont vérifiées et mises à jour régulièrement.',
            ),

            const SizedBox(height: AppSizes.paddingMedium),

            // Équipe
            _buildSection(
              'Équipe de développement',
              'NutriScan a été développé avec passion pour promouvoir une alimentation saine et consciente.',
            ),

            const SizedBox(height: AppSizes.paddingMedium),

            // Contact et liens
            _buildSection(
              'Contact et liens',
              '',
              children: [
                _buildLinkItem(
                  '🌐 Site web',
                  'https://nutriscan.app',
                  Icons.language,
                ),
                _buildLinkItem(
                  '📧 Email',
                  'mailto:contact@nutriscan.app',
                  Icons.email,
                ),
                _buildLinkItem(
                  '🐙 GitHub',
                  'https://github.com/nutriscan-app',
                  Icons.code,
                ),
                _buildLinkItem(
                  '📱 Support',
                  'https://nutriscan.app/support',
                  Icons.support_agent,
                ),
              ],
            ),

            const SizedBox(height: AppSizes.paddingMedium),

            // Informations légales
            _buildSection(
              'Informations légales',
              '',
              children: [
                _buildLegalItem('Politique de confidentialité', () {
                  _launchURL('https://nutriscan.app/privacy');
                }),
                _buildLegalItem('Conditions d\'utilisation', () {
                  _launchURL('https://nutriscan.app/terms');
                }),
                _buildLegalItem('Licence Open Source', () {
                  _launchURL('https://nutriscan.app/license');
                }),
              ],
            ),

            const SizedBox(height: AppSizes.paddingMedium),

            // Remerciements
            _buildSection(
              'Remerciements',
              'Un grand merci à la communauté OpenFoodFacts pour leurs données, ainsi qu\'à tous les contributeurs qui rendent cette application possible.',
            ),

            const SizedBox(height: AppSizes.paddingLarge),

            // Copyright
            Center(
              child: Text(
                '© 2024 NutriScan. Tous droits réservés.',
                style: AppTextStyles.body2.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content, {List<Widget>? children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.heading3.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: AppSizes.paddingSmall),
        if (content.isNotEmpty) Text(content, style: AppTextStyles.body2),
        if (children != null) ...[
          const SizedBox(height: AppSizes.paddingSmall),
          ...children,
        ],
      ],
    );
  }

  Widget _buildFeatureItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.paddingSmall),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: AppSizes.paddingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.body1.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: AppTextStyles.body2.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkItem(String title, String url, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.paddingSmall),
      child: InkWell(
        onTap: () => _launchURL(url),
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingSmall),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 20),
              const SizedBox(width: AppSizes.paddingSmall),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.body1.copyWith(
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              Icon(Icons.open_in_new, color: AppColors.primary, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegalItem(String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.paddingSmall),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingSmall),
          child: Row(
            children: [
              Icon(Icons.description, color: AppColors.textSecondary, size: 20),
              const SizedBox(width: AppSizes.paddingSmall),
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.body1.copyWith(
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
