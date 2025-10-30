class ApiConsts {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
  static const String imageOriginalUrl = 'https://image.tmdb.org/t/p/original';
  static const String apiKey = '29cf44b93ca83bf48d9356395476f7ad';

  // Endpoints
  static const String popularMovies = '/movie/popular';
  static const String nowPlayingMovies = '/movie/now_playing';
  static const String topRatedMovies = '/movie/top_rated';
  static const String discoverMovies = '/discover/movie';
  static const String searchMovies = '/search/movie';

  // Dynamic endpoints
  static String movieDetails(int id) => '/movie/$id';
  static String movieCredits(int id) => '/movie/$id/credits';

  // Genre IDs
  static const genreDrama = 18;
  static const genreFantasy = 14;
  static const genreRomance = 10749;
  static const genreAction = 28;
  static const genreAnimation = 16;
  static const genreThriller = 53;
}
