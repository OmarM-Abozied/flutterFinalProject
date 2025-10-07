import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/api_service.dart';

class MovieProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Movie> _movies = [];
  List<Movie> get movies => _movies;

  List<Movie> _searchResults = [];
  List<Movie> get searchResults => _searchResults;

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  MovieProvider() {
    fetchTrendingMovies();
  }

  Future<void> fetchTrendingMovies() async {
    _isLoading = true;
    notifyListeners();
    try {
      _movies = await _apiService.fetchTrendingMovies();
    } catch (_) {
      _movies = [];
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchMovies(String query) async {
    _isLoading = true;
    notifyListeners();
    try {
      _searchResults = await _apiService.searchMovies(query);
    } catch (_) {
      _searchResults = [];
    }
    _isLoading = false;
    notifyListeners();
  }
}
