class ApiConsts {
  // Base URLs
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
  static const String imageOriginalUrl = 'https://image.tmdb.org/t/p/original';

  // API Key
  static const String apiKey = '29cf44b93ca83bf48d9356395476f7ad';

  // Endpoints
  static const String popularMovies = '/movie/popular';
  static const String nowPlayingMovies = '/movie/now_playing';
  static const String topRatedMovies = '/movie/top_rated';
  static const String discoverMovies = '/discover/movie';
  static const String searchMovies = '/search/movie';
  static const String genresList = '/genre/movie/list';

  // Movie Details
  static String movieDetails(int movieId) => '/movie/$movieId';
  static String movieCredits(int movieId) => '/movie/$movieId/credits';

  // Genre IDs
  static const int genreDrama = 18;
  static const int genreFantasy = 14;
  static const int genreRomance = 10749;
  static const int genreAction = 28;
  static const int genreAnimation = 16;
  static const int genreThriller = 53;
}