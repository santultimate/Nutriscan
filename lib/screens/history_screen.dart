import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/history_provider.dart';
import '../utils/constants.dart';
import 'product_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Tous'),
            Tab(text: 'Favoris'),
            Tab(text: 'Statistiques'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: _showClearHistoryDialog,
            tooltip: 'Vider l\'historique',
          ),
        ],
      ),
      body: Column(
        children: [
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMedium),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Rechercher dans l\'historique...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          // Contenu des onglets
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildHistoryTab(false),
                _buildHistoryTab(true),
                _buildStatisticsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTab(bool favoritesOnly) {
    return Consumer<HistoryProvider>(
      builder: (context, historyProvider, child) {
        List<dynamic> items = favoritesOnly
            ? historyProvider.favorites
            : historyProvider.searchHistory(_searchQuery);

        if (items.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  favoritesOnly ? Icons.favorite_border : Icons.history,
                  size: 64,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: AppSizes.paddingMedium),
                Text(
                  favoritesOnly
                      ? 'Aucun favori'
                      : 'Aucun scan dans l\'historique',
                  style: AppTextStyles.body1.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSizes.paddingSmall),
                Text(
                  favoritesOnly
                      ? 'Ajoutez des produits à vos favoris'
                      : 'Commencez par scanner un produit',
                  style: AppTextStyles.body2.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final history = items[index];
            return _buildHistoryItem(history);
          },
        );
      },
    );
  }

  Widget _buildHistoryItem(dynamic history) {
    final dateFormat = DateFormat('dd/MM/yyyy à HH:mm');

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingMedium),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: history.scanType == 'barcode'
              ? AppColors.primary
              : AppColors.accent,
          child: Icon(
            history.scanType == 'barcode'
                ? Icons.qr_code_scanner
                : Icons.camera_alt,
            color: Colors.white,
            size: 20,
          ),
        ),
        title: Text(
          history.product.name ?? 'Produit inconnu',
          style: AppTextStyles.body1,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              history.product.brand ?? 'Marque inconnue',
              style: AppTextStyles.body2,
            ),
            Text(
              dateFormat.format(history.scanDate),
              style: AppTextStyles.caption,
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                history.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: history.isFavorite ? Colors.red : null,
              ),
              onPressed: () {
                context.read<HistoryProvider>().toggleFavorite(history.id);
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _showDeleteDialog(history.id),
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  ProductDetailScreen(product: history.product),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatisticsTab() {
    return Consumer<HistoryProvider>(
      builder: (context, historyProvider, child) {
        final stats = historyProvider.getStatistics();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.paddingLarge),
          child: Column(
            children: [
              // Statistiques générales
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingLarge),
                  child: Column(
                    children: [
                      Text(
                        'Statistiques générales',
                        style: AppTextStyles.heading2,
                      ),
                      const SizedBox(height: AppSizes.paddingLarge),
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              'Total scans',
                              stats['totalScans'].toString(),
                              Icons.qr_code_scanner,
                              AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: AppSizes.paddingMedium),
                          Expanded(
                            child: _buildStatCard(
                              'Favoris',
                              stats['totalFavorites'].toString(),
                              Icons.favorite,
                              Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.paddingLarge),

              // Types de scan
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingLarge),
                  child: Column(
                    children: [
                      Text('Types de scan', style: AppTextStyles.heading3),
                      const SizedBox(height: AppSizes.paddingMedium),
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              'Codes-barres',
                              stats['barcodeScans'].toString(),
                              Icons.qr_code_scanner,
                              AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: AppSizes.paddingMedium),
                          Expanded(
                            child: _buildStatCard(
                              'Photos',
                              stats['photoScans'].toString(),
                              Icons.camera_alt,
                              AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.paddingLarge),

              // Score de santé
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingLarge),
                  child: Column(
                    children: [
                      Text(
                        'Score de santé moyen',
                        style: AppTextStyles.heading3,
                      ),
                      const SizedBox(height: AppSizes.paddingMedium),
                      _buildStatCard(
                        'Produits sains',
                        '${stats['averageHealthScore'].toStringAsFixed(1)}%',
                        Icons.health_and_safety,
                        AppColors.success,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMedium),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: AppSizes.paddingSmall),
          Text(value, style: AppTextStyles.heading2.copyWith(color: color)),
          Text(title, style: AppTextStyles.body2, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  void _showDeleteDialog(String historyId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer'),
        content: const Text(
          'Voulez-vous supprimer cet élément de l\'historique ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              context.read<HistoryProvider>().removeFromHistory(historyId);
              Navigator.pop(context);
            },
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  void _showClearHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Vider l\'historique'),
        content: const Text(
          'Voulez-vous supprimer tout l\'historique ? Cette action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              context.read<HistoryProvider>().clearHistory();
              Navigator.pop(context);
            },
            child: const Text('Vider'),
          ),
        ],
      ),
    );
  }
}
