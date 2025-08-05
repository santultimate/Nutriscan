import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../utils/constants.dart';
import '../widgets/product_card.dart';
import '../widgets/scan_options.dart';
import '../widgets/search_bar.dart';
import '../widgets/app_drawer.dart';
import 'history_screen.dart';
import 'about_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Consumer<ProductProvider>(
          builder: (context, productProvider, child) {
            return CustomScrollView(
              slivers: [
                // App Bar
                SliverAppBar(
                  expandedHeight: 120,
                  floating: false,
                  pinned: true,
                  backgroundColor: AppColors.primary,
                  leading: Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                      tooltip: 'Menu',
                    ),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.history),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HistoryScreen(),
                          ),
                        );
                      },
                      tooltip: 'Historique',
                    ),
                    IconButton(
                      icon: const Icon(Icons.info_outline),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AboutScreen(),
                          ),
                        );
                      },
                      tooltip: 'À propos',
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      AppStrings.appName,
                      style: AppTextStyles.heading1.copyWith(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    background: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppColors.primary, AppColors.primaryDark],
                        ),
                      ),
                      child: Center(
                        child: Text(
                          AppStrings.appTagline,
                          style: AppTextStyles.body2.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Search Bar
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingMedium),
                    child: CustomSearchBar(
                      controller: _searchController,
                      onSearch: (query) {
                        if (query.isNotEmpty) {
                          productProvider.searchProducts(query);
                        } else {
                          productProvider.clearSearchResults();
                        }
                      },
                    ),
                  ),
                ),

                // Scan Options
                if (productProvider.searchResults.isEmpty &&
                    productProvider.currentProduct == null)
                  const SliverToBoxAdapter(child: ScanOptions()),

                // Loading Indicator
                if (productProvider.isLoading)
                  const SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(AppSizes.paddingLarge),
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),

                // Error Message
                if (productProvider.error != null)
                  SliverToBoxAdapter(
                    child: Container(
                      margin: const EdgeInsets.all(AppSizes.paddingMedium),
                      padding: const EdgeInsets.all(AppSizes.paddingMedium),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(
                          AppSizes.radiusMedium,
                        ),
                        border: Border.all(
                          color: AppColors.error.withOpacity(0.3),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: AppColors.error,
                            size: 48,
                          ),
                          const SizedBox(height: AppSizes.paddingMedium),
                          Text(
                            productProvider.error!,
                            style: AppTextStyles.body1.copyWith(
                              color: AppColors.error,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSizes.paddingMedium),
                          ElevatedButton(
                            onPressed: () {
                              productProvider.setError(null);
                              if (_searchController.text.isNotEmpty) {
                                productProvider.searchProducts(
                                  _searchController.text,
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.error,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text(AppStrings.tryAgain),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Current Product
                if (productProvider.currentProduct != null)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSizes.paddingMedium),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailScreen(
                                product: productProvider.currentProduct!,
                              ),
                            ),
                          );
                        },
                        child: ProductCard(
                          product: productProvider.currentProduct!,
                          showAlternatives: true,
                        ),
                      ),
                    ),
                  ),

                // Search Results
                if (productProvider.searchResults.isNotEmpty)
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final product = productProvider.searchResults[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingMedium,
                          vertical: AppSizes.paddingSmall,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            productProvider.selectProduct(product);
                            _searchController.clear();
                          },
                          child: ProductCard(
                            product: product,
                            showAlternatives: false,
                          ),
                        ),
                      );
                    }, childCount: productProvider.searchResults.length),
                  ),

                // Empty State
                if (!productProvider.isLoading &&
                    productProvider.error == null &&
                    productProvider.currentProduct == null &&
                    productProvider.searchResults.isEmpty)
                  SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.qr_code_scanner,
                            size: 80,
                            color: AppColors.textSecondary.withOpacity(0.5),
                          ),
                          const SizedBox(height: AppSizes.paddingLarge),
                          Text(
                            'Scannez un produit pour commencer',
                            style: AppTextStyles.heading3.copyWith(
                              color: AppColors.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSizes.paddingMedium),
                          Text(
                            'Ou recherchez un produit par nom',
                            style: AppTextStyles.body2,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
