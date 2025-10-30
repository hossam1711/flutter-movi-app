import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants/api_consts.dart';
import '../models/movie.dart';
import '../models/movie_response.dart';
import '../models/cast_member.dart';


class ApiService {
  Future<List<Movie>> _fetchMovies(String endpoint, [Map<String, String>? params]) async {
    final uri = Uri.parse('${ApiConsts.baseUrl}$endpoint').replace(
      queryParameters: {'api_key': ApiConsts.apiKey, 'language': 'en-US', 'page': '1', ...?params},
    );
    final res = await http.get(uri);
    if (res.statusCode != 200) throw Exception('Failed to load movies');
    return MovieResponse.fromJson(json.decode(res.body)).results;
  }

  Future<List<Movie>> getPopularMovies() => _fetchMovies(ApiConsts.popularMovies);
  Future<List<Movie>> getTopRatedMovies() => _fetchMovies(ApiConsts.topRatedMovies);
  Future<List<Movie>> getNowPlayingMovies() => _fetchMovies(ApiConsts.nowPlayingMovies);
  Future<List<Movie>> getMoviesByGenre(int id) => _fetchMovies(ApiConsts.discoverMovies, {'with_genres': '$id'});
  Future<List<Movie>> searchMovies(String q) => _fetchMovies(ApiConsts.searchMovies, {'query': q});

  Future<Movie> getMovieDetails(int id) async {
    final url = Uri.parse('${ApiConsts.baseUrl}${ApiConsts.movieDetails(id)}?api_key=${ApiConsts.apiKey}');
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception('Failed to load movie');
    return Movie.fromJson(json.decode(res.body));
  }

  Future<Map<String, dynamic>> getMovieCredits(int id) async {
    final url = Uri.parse('${ApiConsts.baseUrl}${ApiConsts.movieCredits(id)}?api_key=${ApiConsts.apiKey}');
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception('Failed to load credits');
    final data = json.decode(res.body);
    return {
      'cast': (data['cast'] as List).map((e) => CastMember.fromJson(e)).toList(),

    };
  }
}
