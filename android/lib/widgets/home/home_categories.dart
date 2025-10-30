import 'package:flutter/material.dart';
import '../../providers/movie_provider.dart';
import '../../core/resources/app_colors.dart';
import '../../core/resources/app_text_styles.dart';

class HomeCategories extends StatelessWidget {
  final MovieProvider provider;
  final List<String> categories;

  const HomeCategories({
    super.key,
    required this.provider,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Categories',
          style: AppTextStyles.sectionTitle,
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 45,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = provider.selectedCategory == category;

              return GestureDetector(
                onTap: () {
                  provider.fetchMoviesByCategory(category);
                  provider.setFilterActive(true);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.categorySelected
                        : AppColors.categoryUnselected,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: AppColors.categoryBorder,
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      category,
                      style: isSelected
                          ? AppTextStyles.categorySelected
                          : AppTextStyles.categoryUnselected,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}