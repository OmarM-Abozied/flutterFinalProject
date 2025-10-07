import 'package:dio/dio.dart';
import '../models/movie.dart';
import '../utils/constants.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: TMDB_BASE_URL));

  Future<List<Movie>> fetchTrendingMovies() async {
    try {
      final response = await _dio.get('/trending/movie/week',
          queryParameters: {'api_key': TMDB_API_KEY});
      final List results = response.data['results'];
      return results.map((json) => Movie.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load trending movies');
    }
  }

  Future<List<Movie>> searchMovies(String query) async {
    try {
      final response = await _dio.get('/search/movie',
          queryParameters: {'api_key': TMDB_API_KEY, 'query': query});
      final List results = response.data['results'];
      return results.map((json) => Movie.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to search movies');
    }
  }
}
