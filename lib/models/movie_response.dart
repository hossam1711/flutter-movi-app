import 'movie.dart';

class MovieResponse {
  final int page, totalPages, totalResults;
  final List<Movie> results;

  MovieResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) => MovieResponse(
    page: json['page'] ?? 1,
    results: (json['results'] as List?)?.map((e) => Movie.fromJson(e)).toList() ?? [],
    totalPages: json['total_pages'] ?? 0,
    totalResults: json['total_results'] ?? 0,
  );
}
