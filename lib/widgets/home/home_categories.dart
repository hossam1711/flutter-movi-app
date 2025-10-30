import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/resources/app_colors.dart';
import '../../core/resources/app_text_styles.dart';
import '../../providers/movie_provider.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  static const categories = ['All', 'Action', 'Drama', 'Romance', 'Thriller', 'Fantasy', 'Anime'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Categories', style: AppTextStyles.sectionTitle),
        const SizedBox(height: 16),
        SizedBox(
          height: 45,
          child: Consumer<MovieProvider>(
            builder: (context, provider, _) => ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = provider.selectedCategory == category;

                return GestureDetector(
                  onTap: () {
                    if (category == 'All') {
                      provider.clearSearch();
                    } else {
                      provider.fetchMoviesByCategory(category);
                      provider.setFilterActive(true);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.categorySelected : AppColors.categoryUnselected,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.categoryBorder),
                    ),
                    child: Text(
                      category,
                      style: isSelected
                          ? AppTextStyles.categorySelected
                          : AppTextStyles.categoryUnselected,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}