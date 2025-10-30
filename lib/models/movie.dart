class Movie {
  final int id;
  final String title;
  final String? posterPath, backdropPath, overview, releaseDate;
  final double voteAverage;
  final List<int> genreIds;
  final int? runtime;

  Movie({
    required this.id,
    required this.title,
    this.posterPath,
    this.backdropPath,
    this.overview,
    this.voteAverage = 0,
    this.releaseDate,
    this.genreIds = const [],
    this.runtime,
  });

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
    id: json['id'] ?? 0,
    title: json['title'] ?? '',
    posterPath: json['poster_path'],
    backdropPath: json['backdrop_path'],
    overview: json['overview'] ?? '',
    voteAverage: (json['vote_average'] ?? 0).toDouble(),
    releaseDate: json['release_date'] ?? '',
    genreIds: List<int>.from(json['genre_ids'] ?? []),
    runtime: json['runtime'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'poster_path': posterPath,
    'backdrop_path': backdropPath,
    'overview': overview,
    'vote_average': voteAverage,
    'release_date': releaseDate,
    'genre_ids': genreIds,
    'runtime': runtime,
  };

  String get posterUrl => posterPath != null ? 'https://image.tmdb.org/t/p/w500$posterPath' : '';
  String get backdropUrl => backdropPath != null ? 'https://image.tmdb.org/t/p/original$backdropPath' : '';

  String get durationText {
    if (runtime == null) return '';
    final h = runtime! ~/ 60, m = runtime! % 60;
    return '${h}h ${m}m';
  }
}
