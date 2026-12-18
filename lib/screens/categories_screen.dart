import 'package:flutter/material.dart';
import '../widgets/error_loading.dart';
import '../widgets/category_card.dart';
import '../utils/view_state.dart';
import '../view_models/categories_view_model.dart';

import '../constants/my_app_colors.dart';
import '../models/category_model.dart';
import '../service/init_getit.dart';
import '../service/navigation_service.dart';
import '../widgets/app_bottom_navigation_bar.dart';
import 'cart_screen.dart';
import 'deals_screen.dart';
import 'home_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final CategoriesViewModel _viewModel = getIt<CategoriesViewModel>();

  List<ProductCategory> get _categories => _viewModel.categories;
  bool get _isLoading => _viewModel.state == ViewState.loading;
  String? get _errorMessage => _viewModel.error;

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  Future<void> _fetchCategories() async {
    final request = _viewModel.fetchCategories();
    setState(() {});
    await request;
    if (mounted) setState(() {});
  }

  void _handleNavigation(int index) {
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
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
      appBar: AppBar(
        backgroundColor: MyAppColors.pageBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Categories',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading && _categories.isEmpty
          ? const Center(
              child: CircularProgressIndicator(
                color: MyAppColors.orange,
              ),
            )
          : _errorMessage != null && _categories.isEmpty
              ? _errorState()
              : _categories.isEmpty
                  ? const Center(child: Text('No categories available'))
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
                      itemCount: _categories.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) {
                        final category = _categories[index];
                        return CategoryCard(
                          category: category,
                          onTap: () => getIt<NavigationService>().showScreen(
                            DealsScreen(
                              categorySlug: category.slug,
                              categoryTitle: category.name,
                            ),
                          ),
                        );
                      },
                    ),
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: 1,
        onTap: _handleNavigation,
      ),
    );
  }

  Widget _errorState() => AppErrorWidget(
    errorText: _errorMessage!,
    retryFunction: _fetchCategories,
  );

}
