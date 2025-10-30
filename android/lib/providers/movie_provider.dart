import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/cast_member.dart';
import '../models/crew_member.dart';
import '../services/api_service.dart';
import '../core/constants/api_consts.dart';

class MovieProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  // Movies Lists
  List<Movie> _latestMovies = [];
  List<Movie> _popularMovies = [];
  List<Movie> _topRatedMovies = [];
  List<Movie> _nowPlayingMovies = [];
  List<Movie> _categoryMovies = [];

  // Cast & Crew
  List<CastMember> _cast = [];
  List<CrewMember> _crew = [];

  // Selected Category
  String _selectedCategory = 'Action';

  // Loading States
  bool _isLoadingLatest = false;
  bool _isLoadingPopular = false;
  bool _isLoadingTopRated = false;
  bool _isLoadingNowPlaying = false;
  bool _isLoadingCategory = false;
  bool _isLoadingCredits = false;

  // Search
  List<Movie> _searchResults = [];
  bool _isSearching = false;

  // Filter State
  bool _isFilterActive = false;

  // Getters
  List<Movie> get latestMovies => _latestMovies;
  List<Movie> get popularMovies => _popularMovies;
  List<Movie> get topRatedMovies => _topRatedMovies;
  List<Movie> get nowPlayingMovies => _nowPlayingMovies;
  List<Movie> get categoryMovies => _categoryMovies;
  List<CastMember> get cast => _cast;
  List<CrewMember> get crew => _crew;
  String get selectedCategory => _selectedCategory;
  bool get isLoadingLatest => _isLoadingLatest;
  bool get isLoadingPopular => _isLoadingPopular;
  bool get isLoadingTopRated => _isLoadingTopRated;
  bool get isLoadingNowPlaying => _isLoadingNowPlaying;
  bool get isLoadingCategory => _isLoadingCategory;
  bool get isLoadingCredits => _isLoadingCredits;
  List<Movie> get searchResults => _searchResults;
  bool get isSearching => _isSearching;
  bool get isFilterActive => _isFilterActive;

  // Fetch Latest Movies
  Future<void> fetchLatestMovies() async {
    _isLoadingLatest = true;
    notifyListeners();

    try {
      _latestMovies = await _apiService.getNowPlayingMovies();
    } catch (e) {
      debugPrint('Error fetching latest movies: $e');
    }

    _isLoadingLatest = false;
    notifyListeners();
  }

  // Fetch Popular Movies
  Future<void> fetchPopularMovies() async {
    _isLoadingPopular = true;
    notifyListeners();

    try {
      _popularMovies = await _apiService.getPopularMovies();
    } catch (e) {
      debugPrint('Error fetching popular movies: $e');
    }

    _isLoadingPopular = false;
    notifyListeners();
  }

  // Fetch Top Rated Movies
  Future<void> fetchTopRatedMovies() async {
    _isLoadingTopRated = true;
    notifyListeners();

    try {
      _topRatedMovies = await _apiService.getTopRatedMovies();
    } catch (e) {
      debugPrint('Error fetching top rated movies: $e');
    }

    _isLoadingTopRated = false;
    notifyListeners();
  }

  // Fetch Now Playing Movies
  Future<void> fetchNowPlayingMovies() async {
    _isLoadingNowPlaying = true;
    notifyListeners();

    try {
      _nowPlayingMovies = await _apiService.getNowPlayingMovies();
    } catch (e) {
      debugPrint('Error fetching now playing movies: $e');
    }

    _isLoadingNowPlaying = false;
    notifyListeners();
  }

  // Fetch Movies by Category
  Future<void> fetchMoviesByCategory(String category) async {
    _selectedCategory = category;
    _isLoadingCategory = true;
    notifyListeners();

    try {
      int genreId = _getGenreId(category);
      _categoryMovies = await _apiService.getMoviesByGenre(genreId);
    } catch (e) {
      debugPrint('Error fetching movies by category: $e');
    }

    _isLoadingCategory = false;
    notifyListeners();
  }

  // Fetch Movie Credits
  Future<void> fetchMovieCredits(int movieId) async {
    _isLoadingCredits = true;
    notifyListeners();

    try {
      final credits = await _apiService.getMovieCredits(movieId);
      _cast = credits['cast'];
      _crew = credits['crew'];
    } catch (e) {
      debugPrint('Error fetching movie credits: $e');
    }

    _isLoadingCredits = false;
    notifyListeners();
  }

  // Search Movies
  Future<void> searchMovies(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      _isSearching = false;
      notifyListeners();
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

  // Clear Search
  void clearSearch() {
    _searchResults = [];
    _isSearching = false;
    _isFilterActive = false;
    notifyListeners();
  }

  // Set Filter Active State
  void setFilterActive(bool value) {
    _isFilterActive = value;
    notifyListeners();
  }

  // Helper: Get Genre ID from Category Name
  int _getGenreId(String category) {
    switch (category.toLowerCase()) {
      case 'drama':
        return ApiConsts.genreDrama;
      case 'fantasy':
        return ApiConsts.genreFantasy;
      case 'romance':
        return ApiConsts.genreRomance;
      case 'action':
        return ApiConsts.genreAction;
      case 'anime':
        return ApiConsts.genreAnimation;
      case 'thriller':
        return ApiConsts.genreThriller;
      default:
        return ApiConsts.genreAction;
    }
  }

  // Initialize - Load Initial Data
  Future<void> initialize() async {
    await Future.wait([
      fetchLatestMovies(),
      fetchPopularMovies(),
      fetchTopRatedMovies(),
      fetchNowPlayingMovies(),
      fetchMoviesByCategory(_selectedCategory),
    ]);
  }
}