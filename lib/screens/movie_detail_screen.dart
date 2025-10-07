import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/movie.dart';
import '../providers/favorites_provider.dart';
import '../utils/constants.dart';
// import 'package:cached_network_image/cached_network_image.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;
  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(IMAGE_BASE_URL + movie.posterPath),
            const SizedBox(height: 16),
            Text(movie.title,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Rating: ${movie.rating}'),
            const SizedBox(height: 8),
            Text('Release Date: ${movie.releaseDate}'),
            const SizedBox(height: 16),
            Text(movie.overview),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (favoritesProvider.isFavorite(movie.id)) {
                  favoritesProvider.removeFavorite(movie.id);
                } else {
                  favoritesProvider.addFavorite(movie);
                }
              },
              child: Text(favoritesProvider.isFavorite(movie.id)
                  ? 'Remove from Favorites'
                  : 'Add to Favorites'),
            ),
          ],
        ),
      ),
    );
  }
}
