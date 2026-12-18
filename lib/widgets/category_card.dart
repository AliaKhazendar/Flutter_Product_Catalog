import 'package:flutter/material.dart';
import '../constants/my_app_colors.dart';
import '../models/category_model.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category, required this.onTap});
  final ProductCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final asset = _categoryAsset(category.slug);
    return InkWell(
      borderRadius: BorderRadius.circular(26),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (asset != null)
              Image.asset(
                asset,
                width: 70,
                height: 70,
                fit: BoxFit.contain,
                color: MyAppColors.orange,
                errorBuilder: (s, ss, sss) => const Icon(
                  Icons.category_outlined,
                  size: 58,
                  color: MyAppColors.orange,
                ),
              )
            else
              const Icon(
                Icons.category_outlined,
                size: 58,
                color: MyAppColors.orange,
              ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              child: Text(
                category.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: MyAppColors.orange,
                ),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'View products',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String? _categoryAsset(String slug) {
    final value = slug.toLowerCase();
    if (value.contains('grocer') || value.contains('fruit')) {
      return 'images/fruits.png';
    }
    if (value.contains('vegetable')) return 'images/vegetables.png';
    if (value.contains('dairy')) return 'images/dairy.png';
    if (value.contains('bread') || value.contains('bakery')) {
      return 'images/bread.png';
    }
    if (value.contains('rice')) return 'images/rice.png';
    if (value.contains('egg')) return 'images/egg.png';
    if (value.contains('mushroom')) return 'images/mushroom.png';
    if (value.contains('oat')) return 'images/oats.png';
    return null;
  }
}
