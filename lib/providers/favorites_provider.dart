import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie.dart';

class FavoritesProvider with ChangeNotifier {
  static const String favoritesKey = 'favorites_movies';
  List<Movie> _favorites = [];

  List<Movie> get favorites => _favorites;

  FavoritesProvider() {
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(favoritesKey);
    if (data != null) {
      final List<dynamic> jsonList = json.decode(data);
      _favorites = jsonList.map((e) => Movie.fromJson(e)).toList();
    }
    notifyListeners();
  }

  Future<void> addFavorite(Movie movie) async {
    if (!_favorites.any((m) => m.id == movie.id)) {
      _favorites.add(movie);
      await _save();
    }
    notifyListeners();
  }

  Future<void> removeFavorite(int id) async {
    _favorites.removeWhere((m) => m.id == id);
    await _save();
    notifyListeners();
  }

  bool isFavorite(int id) => _favorites.any((m) => m.id == id);

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final String data = json.encode(_favorites.map((e) => e.toJson()).toList());
    await prefs.setString(favoritesKey, data);
  }
}
