import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../core/resources/app_colors.dart';
import '../core/resources/app_text_styles.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const MovieCard({
    Key? key,
    required this.movie,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Poster
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: movie.posterUrl,
                height: 200,
                width: 140,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  height: 200,
                  width: 140,
                  color: AppColors.cardBackground,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 200,
                  width: 140,
                  color: AppColors.cardBackground,
                  child: const Icon(
                    Icons.movie,
                    color: AppColors.textSecondary,
                    size: 40,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Movie Title
            Text(
              movie.title,
              style: AppTextStyles.movieTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),

            // Movie Duration
            if (movie.durationText.isNotEmpty)
              Text(
                movie.durationText,
                style: AppTextStyles.movieDuration,
              ),
          ],
        ),
      ),
    );
  }
}