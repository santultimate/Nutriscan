import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/app_logo.dart';
import '../screens/history_screen.dart';
import '../screens/about_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Header du drawer
          DrawerHeader(
            padding: const EdgeInsets.all(AppSizes.paddingLarge),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primary, AppColors.primaryDark],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AppLogoWidget(size: 85),
                Text(
                  AppStrings.appName,
                  style: AppTextStyles.heading3.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),

          // Options du menu
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  context,
                  icon: Icons.home,
                  title: 'Accueil',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacementNamed(context, '/');
                  },
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.qr_code_scanner,
                  title: 'Scanner',
                  subtitle: 'Codes-barres et photos',
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.history,
                  title: 'Historique',
                  subtitle: 'Vos scans récents',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HistoryScreen(),
                      ),
                    );
                  },
                ),
                const Divider(),
                _buildDrawerItem(
                  context,
                  icon: Icons.favorite,
                  title: 'Favoris',
                  subtitle: 'Produits préférés',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HistoryScreen(),
                      ),
                    );
                  },
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.analytics,
                  title: 'Statistiques',
                  subtitle: 'Analyses personnelles',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HistoryScreen(),
                      ),
                    );
                  },
                ),
                const Divider(),
                _buildDrawerItem(
                  context,
                  icon: Icons.info_outline,
                  title: 'À propos',
                  subtitle: 'Informations sur l\'app',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AboutScreen(),
                      ),
                    );
                  },
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.help_outline,
                  title: 'Aide',
                  subtitle: 'Guide d\'utilisation',
                  onTap: () {
                    Navigator.pop(context);
                    _showHelpDialog(context);
                  },
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.settings,
                  title: 'Paramètres',
                  subtitle: 'Configuration',
                  onTap: () {
                    Navigator.pop(context);
                    _showSettingsDialog(context);
                  },
                ),
              ],
            ),
          ),

          // Footer du drawer
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingMedium),
            child: Column(
              children: [
                const Divider(),
                const SizedBox(height: AppSizes.paddingSmall),
                Text(
                  'Version 1.0.0',
                  style: AppTextStyles.body2.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSizes.paddingSmall),
                Text(
                  '© 2024 NutriScan',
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

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        title,
        style: AppTextStyles.body1.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: AppTextStyles.body2.copyWith(
                color: AppColors.textSecondary,
              ),
            )
          : null,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingLarge,
        vertical: AppSizes.paddingSmall,
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Aide'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Comment utiliser NutriScan :',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('1. Scannez un code-barres avec le bouton "Code-barres"'),
              Text('2. Ou prenez une photo avec le bouton "Photo"'),
              Text('3. Consultez les informations nutritionnelles'),
              Text('4. Ajoutez aux favoris si nécessaire'),
              Text('5. Consultez votre historique pour revoir vos scans'),
              SizedBox(height: 16),
              Text(
                'Fonctionnalités :',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('• Nutri-Score : Évaluation nutritionnelle'),
              Text('• NOVA : Classification des aliments'),
              Text('• Allergènes : Alertes personnalisées'),
              Text('• Historique : Suivi de vos scans'),
              Text('• Favoris : Produits préférés'),
              Text('• Statistiques : Analyses personnelles'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Paramètres'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Paramètres disponibles :',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text('• Notifications : Alertes allergènes'),
              Text('• Langue : Français (par défaut)'),
              Text('• Thème : Automatique'),
              Text('• Qualité photo : Haute'),
              Text('• Sauvegarde : Activée'),
              SizedBox(height: 16),
              Text(
                'Fonctionnalités à venir :',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('• Mode sombre'),
              Text('• Notifications push'),
              Text('• Export des données'),
              Text('• Synchronisation cloud'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
}
