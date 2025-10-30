import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/movie_card.dart';
import '../core/resources/app_colors.dart';
import '../models/movie.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final favorites = favoritesProvider.favorites;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: AppColors.background,
      ),
      body: favorites.isEmpty
          ? const Center(
        child: Text(
          'No favorite movies yet.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: favorites.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // number of cards in row
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final Movie movie = favorites[index];

            return Stack(
              children: [
                // Movie Card
                MovieCard(
                  movie: movie,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/movie_detail',
                      arguments: movie,
                    );
                  },
                ),

                // Icon heart
                Positioned(
                  top: 2,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      favoritesProvider.removeFavorite(movie);
                    },
                    child: const Icon(
                      Icons.favorite,
                      color: AppColors.error,
                      size: 28,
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
