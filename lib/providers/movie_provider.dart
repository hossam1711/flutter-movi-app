import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/cast_member.dart';
import '../services/api_service.dart';
import '../core/constants/api_consts.dart';

class MovieProvider with ChangeNotifier {
  final _apiService = ApiService();

  // Movies Lists
  List<Movie> _latestMovies = [];
  List<Movie> _popularMovies = [];
  List<Movie> _topRatedMovies = [];
  List<Movie> _nowPlayingMovies = [];
  List<Movie> _categoryMovies = [];
  List<Movie> _searchResults = [];

  // Cast
  List<CastMember> _cast = [];

  // States
  String _selectedCategory = 'Action';
  bool _isLoadingLatest = false;
  bool _isLoadingPopular = false;
  bool _isLoadingTopRated = false;
  bool _isLoadingNowPlaying = false;
  bool _isLoadingCategory = false;
  bool _isLoadingCredits = false;
  bool _isSearching = false;
  bool _isFilterActive = false;

  // Getters
  List<Movie> get latestMovies => _latestMovies;
  List<Movie> get popularMovies => _popularMovies;
  List<Movie> get topRatedMovies => _topRatedMovies;
  List<Movie> get nowPlayingMovies => _nowPlayingMovies;
  List<Movie> get categoryMovies => _categoryMovies;
  List<Movie> get searchResults => _searchResults;
  List<CastMember> get cast => _cast;
  String get selectedCategory => _selectedCategory;
  bool get isLoadingLatest => _isLoadingLatest;
  bool get isLoadingPopular => _isLoadingPopular;
  bool get isLoadingTopRated => _isLoadingTopRated;
  bool get isLoadingNowPlaying => _isLoadingNowPlaying;
  bool get isLoadingCategory => _isLoadingCategory;
  bool get isLoadingCredits => _isLoadingCredits;
  bool get isSearching => _isSearching;
  bool get isFilterActive => _isFilterActive;

  // Generic Fetch Method
  Future<void> _fetchMovies(
      Future<List<Movie>> Function() apiCall,
      Function(List<Movie>) setter,
      Function(bool) loadingSetter,
      ) async {
    loadingSetter(true);
    notifyListeners();
    try {
      setter(await apiCall());
    } catch (e) {
      debugPrint('Error fetching movies: $e');
    }
    loadingSetter(false);
    notifyListeners();
  }

  Future<void> fetchLatestMovies() => _fetchMovies(
    _apiService.getNowPlayingMovies,
        (movies) => _latestMovies = movies,
        (loading) => _isLoadingLatest = loading,
  );

  Future<void> fetchPopularMovies() => _fetchMovies(
    _apiService.getPopularMovies,
        (movies) => _popularMovies = movies,
        (loading) => _isLoadingPopular = loading,
  );

  Future<void> fetchTopRatedMovies() => _fetchMovies(
    _apiService.getTopRatedMovies,
        (movies) => _topRatedMovies = movies,
        (loading) => _isLoadingTopRated = loading,
  );

  Future<void> fetchNowPlayingMovies() => _fetchMovies(
    _apiService.getNowPlayingMovies,
        (movies) => _nowPlayingMovies = movies,
        (loading) => _isLoadingNowPlaying = loading,
  );

  Future<void> fetchMoviesByCategory(String category) async {
    _selectedCategory = category;
    await _fetchMovies(
          () => _apiService.getMoviesByGenre(_getGenreId(category)),
          (movies) => _categoryMovies = movies,
          (loading) => _isLoadingCategory = loading,
    );
  }

  Future<void> fetchMovieCredits(int movieId) async {
    _isLoadingCredits = true;
    notifyListeners();
    try {
      final credits = await _apiService.getMovieCredits(movieId);
      _cast = credits['cast'];
    } catch (e) {
      debugPrint('Error fetching movie credits: $e');
    }
    _isLoadingCredits = false;
    notifyListeners();
  }

  Future<void> searchMovies(String query) async {
    if (query.isEmpty) {
      clearSearch();
      return;
    }

    _isSearching = true;
    notifyListeners();
    try {
      _searchResults = await _apiService.searchMovies(query);
    } catch (e) {
      debugPrint('Error searching movies: $e');
    }
    _isSearching = false;
    notifyListeners();
  }

  void clearSearch() {
    _searchResults = [];
    _isSearching = false;
    _isFilterActive = false;
    notifyListeners();
  }

  void setFilterActive(bool value) {
    _isFilterActive = value;
    notifyListeners();
  }

  int _getGenreId(String category) {
    final genres = {
      'drama': ApiConsts.genreDrama,
      'fantasy': ApiConsts.genreFantasy,
      'romance': ApiConsts.genreRomance,
      'action': ApiConsts.genreAction,
      'anime': ApiConsts.genreAnimation,
    };
    return genres[category.toLowerCase()] ?? ApiConsts.genreAction;
  }

  Future<void> initialize() => Future.wait([
    fetchLatestMovies(),
    fetchPopularMovies(),
    fetchTopRatedMovies(),
    fetchNowPlayingMovies(),
    fetchMoviesByCategory(_selectedCategory),
  ]);
}