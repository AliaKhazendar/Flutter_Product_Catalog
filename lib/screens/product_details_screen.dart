import 'package:flutter/material.dart';
import '../utils/view_state.dart';
import '../view_models/cart_view_model.dart';
import '../view_models/product_details_view_model.dart';

import '../constants/my_app_colors.dart';
import '../models/product_model.dart';
import '../service/init_getit.dart';
import '../widgets/app_bottom_navigation_bar.dart';
import '../widgets/error_loading.dart';
import 'cart_screen.dart';
import 'categories_screen.dart';
import 'home_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({
    super.key,
    required this.productId,
    this.initialProduct,
  });

  final int productId;
  final Product? initialProduct;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final ProductDetailsViewModel _viewModel = getIt<ProductDetailsViewModel>();
  final CartViewModel _cartViewModel = getIt<CartViewModel>();

  Product? get _product => _viewModel.product;
  bool get _isLoading => _viewModel.state == ViewState.loading;
  String? get _errorMessage => _viewModel.error;
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _viewModel.product = widget.initialProduct;
    _fetchProduct();
  }

  Future<void> _fetchProduct() async {
    final request = _viewModel.fetchProductDetails(widget.productId);
    setState(() {});
    await request;
    if (mounted) setState(() {});
  }

  void _addToCart(Product product) {
    _cartViewModel.addToCart(product);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.title} added to cart'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.black87,
      ),
    );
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
  Widget build(BuildContext context) {
    Widget body;

    if (_product == null && _isLoading) {
      body = const Center(
        child: CircularProgressIndicator(color: MyAppColors.orange),
      );
    } else if (_product == null) {
      body = AppErrorWidget(
        errorText: _errorMessage ?? 'Product not found.',
        retryFunction: _fetchProduct,
      );
    } else {
      body = _buildDetails(_product!);
    }

    return Scaffold(
      backgroundColor: MyAppColors.pageBackground,
      body: Stack(
        children: [
          body,
          if (_product != null && _isLoading)
            const Positioned(
              top: 48,
              right: 18,
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: MyAppColors.orange,
                ),
              ),
            ),
          if (_product != null && _errorMessage != null)
            Positioned(
              top: 44,
              left: 16,
              right: 16,
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                      TextButton(
                        onPressed: _fetchProduct,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: 2,
        onTap: _handleNavigation,
      ),
    );
  }

  Widget _buildDetails(Product product) {
    final gallery = product.images.isNotEmpty
        ? product.images
        : <String>[product.thumbnail];

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 320,
              child: Stack(
                children: [
                  PageView.builder(
                    itemCount: gallery.length,
                    itemBuilder: (context, index) {
                      return Container(
                        color: const Color(0xFFF5C18A),
                        width: double.infinity,
                        child: Image.network(
                          gallery[index],
                          fit: BoxFit.cover,
                          errorBuilder: (s, ss, sss) => const Icon(
                            Icons.image_not_supported_outlined,
                            size: 60,
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    top: 8,
                    left: 12,
                    child: _roundIconButton(
                      icon: Icons.arrow_back,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite_border,
                        color: Colors.black,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -22),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 26),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.category.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10,
                        letterSpacing: 1.1,
                        color: MyAppColors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      product.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          '\$${product.discountedPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: MyAppColors.orange,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (product.discountPercentage > 0) ...[
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF1C7),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              '${product.discountPercentage.toStringAsFixed(0)}% OFF',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: MyAppColors.yellow,
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          product.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Product rating',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        const Spacer(),
                        Text(
                          product.isInStock
                              ? '${product.stock} in stock'
                              : 'Out of stock',
                          style: TextStyle(
                            fontSize: 12,
                            color: product.isInStock ? Colors.green : Colors.red,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        _tabButton('Description', 0),
                        _tabButton('Review', 1),
                        _tabButton('Discussion', 2),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (_selectedTab == 0)
                      Text(
                        product.description.isEmpty
                            ? 'No description available.'
                            : product.description,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.7,
                          color: Color(0xFF666666),
                        ),
                      )
                    else if (_selectedTab == 1)
                      Text(
                        'Average customer rating: ${product.rating.toStringAsFixed(1)} out of 5.',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF666666),
                        ),
                      )
                    else
                      const Text(
                        'There are no discussions for this product yet.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF666666),
                        ),
                      ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2F2F2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.favorite_border,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 48,
                            child: ElevatedButton.icon(
                              onPressed: product.isInStock
                                  ? () => _addToCart(product)
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: MyAppColors.yellow,
                                foregroundColor: Colors.black,
                                disabledBackgroundColor: Colors.grey.shade300,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              icon: const Icon(Icons.shopping_cart_outlined),
                              label: const Text(
                                'ADD TO CART',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String label, int index) {
    final selected = _selectedTab == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() => _selectedTab = index);
        },
        child: Padding(
          padding: const EdgeInsets.only(bottom: 9),
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  color: selected ? MyAppColors.orange : Colors.grey,
                ),
              ),
              const SizedBox(height: 7),
              Container(
                height: 2,
                color: selected
                    ? MyAppColors.orange
                    : const Color(0xFFEDEDED),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roundIconButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.black, size: 20),
        onPressed: onPressed,
      ),
    );
  }
}
