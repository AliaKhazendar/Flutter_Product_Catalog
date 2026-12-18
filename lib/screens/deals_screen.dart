import 'dart:async';

import 'package:flutter/material.dart';
import '../view_models/products_view_model.dart';

import '../constants/api_constants.dart';
import '../constants/my_app_colors.dart';
import '../models/product_model.dart';
import '../service/init_getit.dart';
import '../service/navigation_service.dart';
import '../widgets/app_bottom_navigation_bar.dart';
import '../widgets/error_loading.dart';
import '../widgets/product_widget.dart';
import 'cart_screen.dart';
import 'categories_screen.dart';
import 'home_screen.dart';
import 'product_details_screen.dart';

class DealsScreen extends StatefulWidget {
  const DealsScreen({
    super.key,
    this.categorySlug,
    this.categoryTitle,
    this.selectedNavIndex = 1,
  });

  final String? categorySlug;
  final String? categoryTitle;
  final int selectedNavIndex;

  @override
  State<DealsScreen> createState() => _DealsScreenState();
}

class _DealsScreenState extends State<DealsScreen> {
  final ProductsViewModel _viewModel = getIt<ProductsViewModel>();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  Timer? _searchTimer;

  List<Product> get _products => _viewModel.products;
  bool get _isLoading => _viewModel.isLoading;
  bool get _isFetchingMore => _viewModel.isFetchingMore;
  String? get _errorMessage => _viewModel.error;
  String get _searchQuery => _viewModel.searchQuery;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _fetchProducts(refresh: true);
  }

  Future<void> _fetchProducts({bool refresh = false, String? query}) async {
    if (!mounted) return;
    final request = _viewModel.fetchProducts(
      refresh: refresh,
      query: query,
      categorySlug: widget.categorySlug,
    );
    setState(() {});
    await request;
    if (mounted) setState(() {});
  }

  void _onSearchChanged(String value) {
    _searchTimer?.cancel();
    setState(() => _viewModel.prepareSearch(value));
    _searchTimer = Timer(ApiConstants.searchDebounce, () {
      _fetchProducts(refresh: true, query: value);
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients ||
        _viewModel.isLoading || _viewModel.isFetchingMore ||
        !_viewModel.hasMore || _viewModel.error != null) return;

    if (_scrollController.position.extentAfter <
        ApiConstants.paginationThreshold) {
      _fetchProducts();
    }
  }

  void _sortByPrice({required bool ascending}) {
    setState(() => _viewModel.sortByPrice(ascending: ascending));
  }

  void _sortByRating() {
    setState(_viewModel.sortByRating);
  }

  void _showSortOptions() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Sort products',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.arrow_upward),
              title: const Text('Price: low to high'),
              onTap: () {
                _sortByPrice(ascending: true);
                Navigator.pop(sheetContext);
              },
            ),
            ListTile(
              leading: const Icon(Icons.arrow_downward),
              title: const Text('Price: high to low'),
              onTap: () {
                _sortByPrice(ascending: false);
                Navigator.pop(sheetContext);
              },
            ),
            ListTile(
              leading: const Icon(Icons.star_outline),
              title: const Text('Top rated'),
              onTap: () {
                _sortByRating();
                Navigator.pop(sheetContext);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openProduct(Product product) {
    getIt<NavigationService>().showScreen(ProductDetailsScreen(
          productId: product.id,
          initialProduct: product,
        ));
  }

  void _handleNavigation(int index) {
    if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CartScreen()),
      );
    } else if (index == 0) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (route) => false,
      );
    } else if (index == 1) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const CategoriesScreen()),
        (route) => false,
      );
    }
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    _searchController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.categoryTitle ?? 'Deals';

    return Scaffold(
      backgroundColor: MyAppColors.pageBackground,
      appBar: AppBar(
        backgroundColor: MyAppColors.yellow,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _showSortOptions,
            icon: const Icon(Icons.tune, color: Colors.black),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: MyAppColors.yellow,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search here',
                  hintStyle: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 13,
                  ),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                    onPressed: () {
                      _searchController.clear();
                      _onSearchChanged('');
                    },
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          Expanded(child: _productsBody()),
        ],
      ),
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: widget.selectedNavIndex,
        onTap: _handleNavigation,
      ),
    );
  }

  Widget _productsBody() {
    if (_isLoading && _products.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: MyAppColors.orange),
      );
    }

    if (_errorMessage != null && _products.isEmpty) {
      return AppErrorWidget(
        errorText: _errorMessage!,
        retryFunction: () => _fetchProducts(refresh: true, query: _searchQuery),
      );
    }

    if (_products.isEmpty) {
      return const Center(
        child: Text(
          'No results found',
          style: TextStyle(
            color: Colors.grey,
          ),
        ),
      );
    }

    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(14),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: _products.length +
          ((_viewModel.hasMore || _isFetchingMore || _errorMessage != null) ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= _products.length) {
          if (_errorMessage != null) {
            return Center(
              child: TextButton(
                onPressed: () => _fetchProducts(),
                child: const Text('Load more failed. Retry'),
              ),
            );
          }
          if (_isFetchingMore) {
            return const Center(
              child: CircularProgressIndicator(color: MyAppColors.orange),
            );
          }
          return Center(
            child: TextButton(
              onPressed: () => _fetchProducts(),
              child: const Text('Load more'),
            ),
          );
        }

        final product = _products[index];
        return ProductWidget(
          product: product,
          onTap: () => _openProduct(product),
        );
      },
    );
  }
}
