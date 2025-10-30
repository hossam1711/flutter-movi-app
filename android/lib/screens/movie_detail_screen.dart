import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../providers/movie_provider.dart';
import '../core/resources/app_colors.dart';
import '../core/resources/app_text_styles.dart';
import '../widgets/cast_list.dart';
import '../widgets/loading_indicator.dart';
import '../providers/favorites_provider.dart';

class MovieDetailScreen extends StatefulWidget {
  final Movie movie;

  const MovieDetailScreen({
    Key? key,
    required this.movie,
  }) : super(key: key);

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().fetchMovieCredits(widget.movie.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Consumer<MovieProvider>(
        builder: (context, provider, child) {
          return CustomScrollView(
            slivers: [
              _buildSliverAppBar(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.movie.title, style: AppTextStyles.h2),
                      const SizedBox(height: 8),
                      _buildMovieInfo(),
                      const SizedBox(height: 24),

                      const Text('Overview', style: AppTextStyles.h3),
                      const SizedBox(height: 8),
                      Text(widget.movie.overview, style: AppTextStyles.bodyMedium),
                      const SizedBox(height: 32),

                      // Cast only
                      _buildCastSection(provider),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSliverAppBar() {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFav = favoritesProvider.isFavorite(widget.movie);

    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: AppColors.background,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: isFav ? Colors.red : AppColors.textPrimary,
          ),
          onPressed: () {
            favoritesProvider.toggleFavorite(widget.movie);
            setState(() {});
          },
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: widget.movie.backdropUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: AppColors.cardBackground,
                child: const LoadingIndicator(),
              ),
              errorWidget: (context, url, error) => Container(
                color: AppColors.cardBackground,
                child: const Icon(
                  Icons.movie,
                  color: AppColors.textSecondary,
                  size: 60,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.background.withOpacity(0.7),
                    AppColors.background,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMovieInfo() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            children: [
              const Icon(Icons.star, color: AppColors.textPrimary, size: 16),
              const SizedBox(width: 4),
              Text(
                widget.movie.voteAverage.toStringAsFixed(1),
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        if (widget.movie.durationText.isNotEmpty) ...[
          const Icon(Icons.access_time, color: AppColors.textSecondary, size: 16),
          const SizedBox(width: 4),
          Text(
            widget.movie.durationText,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: 16),
        ],
        const Icon(Icons.calendar_today, color: AppColors.textSecondary, size: 16),
        const SizedBox(width: 4),
        Text(
          widget.movie.releaseDate.split('-')[0],
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildCastSection(MovieProvider provider) {
    if (provider.isLoadingCredits) {
      return const SizedBox(
        height: 150,
        child: LoadingIndicator(),
      );
    }

    if (provider.cast.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Cast', style: AppTextStyles.h3),
        const SizedBox(height: 12),
        CastList(cast: provider.cast),
      ],
    );
  }
}
