import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../core/resources/app_colors.dart';
import '../widgets/home/home_search_bar.dart';
import '../widgets/home/home_categories.dart';
import '../widgets/home/movie_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = [
    'All',
    'Drama',
    'Fantasy',
    'Romance',
    'Action',
    'Anime',
    'Thriller',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().initialize();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // AI Chat Suggestion widget
  Widget _buildAiChatSuggestion() {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.15),
            AppColors.primary.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.chat_bubble_outline,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need help choosing a movie?',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Use AI Chat to get personalized movie recommendations.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            color: AppColors.primary,
            size: 18,
          ),
        ],
      ),
    );
  }

  // Empty State widget
  Widget _buildEmptyState(String message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
      child: Column(
        children: [
          Icon(
            Icons.movie_outlined,
            size: 64,
            color: AppColors.textSecondary.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Consumer<MovieProvider>(
          builder: (context, provider, child) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔍 Search Bar
                    HomeSearchBar(
                      controller: _searchController,
                      provider: provider,
                    ),
                    const SizedBox(height: 24),

                    // 🎭 Categories
                    HomeCategories(
                      provider: provider,
                      categories: _categories,
                    ),
                    const SizedBox(height: 24),

                    // 🤖 AI Chat Suggestion
                    _buildAiChatSuggestion(),

                    // 🎬 Main Sections Logic
                    if (provider.isSearching || provider.searchResults.isNotEmpty)
                      MovieSection(
                        title: 'Search Results',
                        movies: provider.searchResults,
                        isLoading: provider.isSearching,
                        onSeeAll: () {},
                      )
                    else if (provider.isFilterActive &&
                        provider.selectedCategory != 'All')
                      provider.categoryMovies.isEmpty && !provider.isLoadingCategory
                          ? _buildEmptyState(
                        'No movies available in category ${provider.selectedCategory}',
                      )
                          : MovieSection(
                        title: provider.selectedCategory,
                        movies: provider.categoryMovies,
                        isLoading: provider.isLoadingCategory,
                        onSeeAll: () {},
                      )
                    else ...[
                        MovieSection(
                          title: 'Popular Movies',
                          movies: provider.popularMovies,
                          isLoading: provider.isLoadingPopular,
                          onSeeAll: () {},
                        ),
                        const SizedBox(height: 32),
                        MovieSection(
                          title: 'Top Rated Movies',
                          movies: provider.topRatedMovies,
                          isLoading: provider.isLoadingTopRated,
                          onSeeAll: () {},
                        ),
                      ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
