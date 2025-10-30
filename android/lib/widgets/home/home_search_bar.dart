import 'package:flutter/material.dart';
import '../../providers/movie_provider.dart';
import '../../core/resources/app_colors.dart';
import '../../core/resources/app_text_styles.dart';

class HomeSearchBar extends StatefulWidget {
  final TextEditingController controller;
  final MovieProvider provider;

  const HomeSearchBar({
    super.key,
    required this.controller,
    required this.provider,
  });

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.searchBarBorder, width: 2),
      ),
      child: TextField(
        controller: widget.controller,
        style: AppTextStyles.bodyLarge,
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: AppTextStyles.searchHint,
          prefixIcon: const Icon(
            Icons.search,
            color: AppColors.textSecondary,
          ),
          suffixIcon: widget.controller.text.isNotEmpty
              ? IconButton(
            icon: const Icon(
              Icons.clear,
              color: AppColors.textSecondary,
            ),
            onPressed: () {
              widget.controller.clear();
              widget.provider.clearSearch();
              setState(() {});
            },
          )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
        onChanged: (value) {
          setState(() {});
          if (value.isNotEmpty) {
            widget.provider.searchMovies(value);
          } else {
            widget.provider.clearSearch();
          }
        },
      ),
    );
  }
}