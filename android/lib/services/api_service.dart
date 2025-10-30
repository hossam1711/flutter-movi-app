import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants/api_consts.dart';
import '../models/movie.dart';
import '../models/movie_response.dart';
import '../models/cast_member.dart';
import '../models/crew_member.dart';

class ApiService {
  // Get Movies by Category/Genre
  Future<List<Movie>> getMoviesByGenre(int genreId) async {
    try {
      final url = Uri.parse(
        '${ApiConsts.baseUrl}${ApiConsts.discoverMovies}?api_key=${ApiConsts.apiKey}&with_genres=$genreId&language=en-US&page=1',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final movieResponse = MovieResponse.fromJson(json.decode(response.body));
        return movieResponse.results;
      } else {
        throw Exception('Failed to load movies');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get Now Playing Movies (Latest)
  Future<List<Movie>> getNowPlayingMovies() async {
    try {
      final url = Uri.parse(
        '${ApiConsts.baseUrl}${ApiConsts.nowPlayingMovies}?api_key=${ApiConsts.apiKey}&language=en-US&page=1',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final movieResponse = MovieResponse.fromJson(json.decode(response.body));
        return movieResponse.results;
      } else {
        throw Exception('Failed to load now playing movies');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get Popular Movies
  Future<List<Movie>> getPopularMovies() async {
    try {
      final url = Uri.parse(
        '${ApiConsts.baseUrl}${ApiConsts.popularMovies}?api_key=${ApiConsts.apiKey}&language=en-US&page=1',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final movieResponse = MovieResponse.fromJson(json.decode(response.body));
        return movieResponse.results;
      } else {
        throw Exception('Failed to load popular movies');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get Top Rated Movies
  Future<List<Movie>> getTopRatedMovies() async {
    try {
      final url = Uri.parse(
        '${ApiConsts.baseUrl}/movie/top_rated?api_key=${ApiConsts.apiKey}&language=en-US&page=1',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final movieResponse = MovieResponse.fromJson(json.decode(response.body));
        return movieResponse.results;
      } else {
        throw Exception('Failed to load top rated movies');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get Movie Details
  Future<Movie> getMovieDetails(int movieId) async {
    try {
      final url = Uri.parse(
        '${ApiConsts.baseUrl}${ApiConsts.movieDetails(movieId)}?api_key=${ApiConsts.apiKey}&language=en-US',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        return Movie.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load movie details');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get Movie Credits (Cast & Crew)
  Future<Map<String, dynamic>> getMovieCredits(int movieId) async {
    try {
      final url = Uri.parse(
        '${ApiConsts.baseUrl}${ApiConsts.movieCredits(movieId)}?api_key=${ApiConsts.apiKey}&language=en-US',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        List<CastMember> cast = (data['cast'] as List)
            .map((json) => CastMember.fromJson(json))
            .toList();

        List<CrewMember> crew = (data['crew'] as List)
            .map((json) => CrewMember.fromJson(json))
            .toList();

        return {
          'cast': cast,
          'crew': crew,
        };
      } else {
        throw Exception('Failed to load movie credits');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Search Movies
  Future<List<Movie>> searchMovies(String query) async {
    try {
      final url = Uri.parse(
        '${ApiConsts.baseUrl}${ApiConsts.searchMovies}?api_key=${ApiConsts.apiKey}&language=en-US&query=$query&page=1',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final movieResponse = MovieResponse.fromJson(json.decode(response.body));
        return movieResponse.results;
      } else {
        throw Exception('Failed to search movies');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}