import 'package:flutter/material.dart';
import '../utils/view_state.dart';
import '../view_models/products_view_model.dart';
import '../view_models/categories_view_model.dart';

import '../constants/my_app_colors.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import '../service/init_getit.dart';
import '../service/navigation_service.dart';
import '../widgets/app_bottom_navigation_bar.dart';
import '../widgets/product_widget.dart';
import 'cart_screen.dart';
import 'categories_screen.dart';
import 'deals_screen.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CategoriesViewModel _categoriesViewModel = getIt<CategoriesViewModel>();
  final ProductsViewModel _productsViewModel = getIt<ProductsViewModel>();

  List<ProductCategory> get _categories => _categoriesViewModel.categories;
  List<Product> get _products => _productsViewModel.products;
  bool get _isLoadingCategories => _categoriesViewModel.state == ViewState.loading;
  bool get _isLoadingProducts => _productsViewModel.isLoading;
  String? get _categoriesError => _categoriesViewModel.error;
  String? get _productsError => _productsViewModel.error;

  @override
  void initState() {
    super.initState();
    _fetchCategories();
    _fetchProducts();
  }

  Future<void> _fetchCategories() async {
    final request = _categoriesViewModel.fetchCategories();
    setState(() {});
    await request;
    if (mounted) setState(() {});
  }

  Future<void> _fetchProducts() async {
    final request = _productsViewModel.fetchProducts(refresh: true);
    setState(() {});
    await request;
    if (mounted) setState(() {});
  }

  void _openProduct(Product product) {
    getIt<NavigationService>().showScreen(ProductDetailsScreen(
          productId: product.id,
          initialProduct: product,
        ));
  }

  void _openDeals() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DealsScreen(selectedNavIndex: 0)),
    );
  }

  void _handleNavigation(int index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CategoriesScreen()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CartScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.pageBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _headerSection(),
                const SizedBox(height: 16),
                _bannerSection(),
                const SizedBox(height: 20),
                _categoriesSection(),
                const SizedBox(height: 20),
                _trendingSection(),
                const SizedBox(height: 16),
                _moreButton(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: 0,
        onTap: _handleNavigation,
      ),
    );
  }

  Widget _headerSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF5F5F5F),
              ),
            ),
            Text(
              'Rafatul Islam',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        Stack(
          children: [
            const Icon(Icons.notifications_outlined, size: 28, color: Colors.black),
            Positioned(
              right: 0,
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: MyAppColors.yellow,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _bannerSection() {
    return SizedBox(
      height: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _bannerCard('images/recipe.png', 'Recomended\nRecipe Today'),
          const SizedBox(width: 12),
          _bannerCard('images/fresh.png', 'Fresh\nDelivery'),
        ],
      ),
    );
  }

  Widget _bannerCard(String image, String title) {
    return Container(
      width: 263,
      height: 150,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey,
      ),
      child: Stack(
        children: [
          Image.asset(
            image,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            bottom: 12,
            left: 12,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoriesSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward, color: Colors.black),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CategoriesScreen()),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 96,
          child: _isLoadingCategories && _categories.isEmpty
              ? const Center(
                  child: CircularProgressIndicator(
                    color: MyAppColors.orange,
                  ),
                )
              : _categoriesError != null && _categories.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _categoriesError!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 11),
                          ),
                          TextButton(
                            onPressed: _fetchCategories,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    )
                  : _categories.isEmpty
                      ? const Center(child: Text('No categories available'))
                      : ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _categories.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 10),
                          itemBuilder: (context, index) =>
                              _categoryCard(_categories[index]),
                        ),
        ),
      ],
    );
  }

  Widget _categoryCard(ProductCategory category) {
    final icon = _categoryIcon(category.slug);

    return InkWell(
      onTap: () {
        getIt<NavigationService>().showScreen(DealsScreen(
              categorySlug: category.slug,
              categoryTitle: category.name,
            ));
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 92,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 34, color: MyAppColors.orange),
            const SizedBox(height: 5),
            Text(
              category.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _categoryIcon(String slug) {
    final value = slug.toLowerCase();
    if (value.contains('grocer') || value.contains('fruit')) {
      return Icons.eco_outlined;
    }
    if (value.contains('beauty')) return Icons.face;
    if (value.contains('fragrance')) return Icons.spa_outlined;
    if (value.contains('furniture')) return Icons.chair_outlined;
    if (value.contains('laptop') || value.contains('computer')) {
      return Icons.laptop_outlined;
    }
    if (value.contains('phone')) return Icons.phone_iphone;
    if (value.contains('vehicle')) return Icons.directions_car;
    if (value.contains('shoe')) return Icons.directions_run;
    return Icons.category_outlined;
  }

  Widget _trendingSection() {
    final products = _products.take(4).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Trending Deals',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward, color: Colors.black),
              onPressed: _openDeals,
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (_isLoadingProducts && products.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(
                color: MyAppColors.orange,
              ),
            ),
          )
        else if (_productsError != null && products.isEmpty)
          Center(
            child: Column(
              children: [
                Text(
                  _productsError!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                TextButton(onPressed: _fetchProducts, child: const Text('Retry')),
              ],
            ),
          )
        else if (products.isEmpty)
          const Center(child: Text('No products available'))
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.76,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductWidget(
                product: product,
                onTap: () => _openProduct(product),
              );
            },
          ),
      ],
    );
  }

  Widget _moreButton() {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: _openDeals,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        child: const Text(
          'More',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
