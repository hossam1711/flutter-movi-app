import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/movie.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Movie> _favorites = [];

  List<Movie> get favorites => _favorites;

  FavoritesProvider() {
    _loadFavorites(); // أول ما البروڤايدر يتعمل، نحمل المفضلات من التخزين
  }

  bool isFavorite(Movie movie) {
    return _favorites.any((m) => m.id == movie.id);
  }

  void toggleFavorite(Movie movie) {
    if (isFavorite(movie)) {
      _favorites.removeWhere((m) => m.id == movie.id);
    } else {
      _favorites.add(movie);
    }
    _saveFavorites();
    notifyListeners();
  }

  void removeFavorite(Movie movie) {
    _favorites.removeWhere((m) => m.id == movie.id);
    _saveFavorites();
    notifyListeners();
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    // نحول كل فيلم لـ JSON
    final List<String> jsonList =
    _favorites.map((movie) => jsonEncode(movie.toJson())).toList();

    await prefs.setStringList('favorites', jsonList);
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonList = prefs.getStringList('favorites');

    if (jsonList != null) {
      _favorites.clear();
      _favorites.addAll(
        jsonList.map((jsonStr) => Movie.fromJson(jsonDecode(jsonStr))).toList(),
      );
      notifyListeners();
    }
  }
}
