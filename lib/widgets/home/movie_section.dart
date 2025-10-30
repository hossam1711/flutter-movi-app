import 'package:flutter/material.dart';
import '../../models/movie.dart';
import '../../core/resources/app_colors.dart';
import '../../core/resources/app_text_styles.dart';
import '../../widgets/movie_card.dart';
import '../../widgets/loading_indicator.dart';
import '../../screens/movie_detail_screen.dart';

class MovieSection extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final bool isLoading;
  final VoidCallback? onSeeAll;

  const MovieSection({
    super.key,
    required this.title,
    required this.movies,
    required this.isLoading,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header with Arrow
        _buildHeader(context),
        const SizedBox(height: 16),

        // Movies List
        _buildMoviesList(context),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.sectionTitle,
        ),
        IconButton(
          onPressed: onSeeAll ?? () {},
          icon: const Icon(
            Icons.arrow_forward_ios,
            color: AppColors.primary,
            size: 20,
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }

  Widget _buildMoviesList(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        height: 200,
        child: LoadingIndicator(),
      );
    }

    if (movies.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'No movies found',
            style: AppTextStyles.bodyMedium,
          ),
        ),
      );
    }

    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return MovieCard(
            movie: movie,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetailScreen(movie: movie),
                ),
              );
            },
          );
        },
      ),
    );
  }
}