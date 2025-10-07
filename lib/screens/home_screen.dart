import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../providers/auth_provider.dart';
import '../screens/movie_detail_screen.dart';
import '../screens/favorites_screen.dart';
import '../widgets/movie_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final _searchFormKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final movieProvider = Provider.of<MovieProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie Explorer'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const FavoritesScreen())),
        backgroundColor: Color.fromARGB(255, 2, 66, 117),
        child: const Icon(Icons.favorite),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 2, 66, 117),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                        "https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80"),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Welcome emily!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => HomeScreen()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout_outlined),
              title: const Text("Logout"),
              onTap: () {
                Provider.of<AuthProvider>(context, listen: false)
                    .logout(context);
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: FormBuilder(
              key: _searchFormKey,
              child: FormBuilderTextField(
                name: 'search',
                decoration: InputDecoration(
                  hintText: 'Search movies...',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      if (_searchFormKey.currentState?.saveAndValidate() ??
                          false) {
                        final query =
                            _searchFormKey.currentState!.value['search'];
                        movieProvider.searchMovies(query);
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: movieProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : GridView.builder(
                    padding: const EdgeInsets.all(8),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, childAspectRatio: 0.6),
                    itemCount:
                        (_searchFormKey.currentState?.value['search'] ?? '')
                                .isEmpty
                            ? movieProvider.movies.length
                            : movieProvider.searchResults.length,
                    itemBuilder: (context, index) {
                      final movie =
                          (_searchFormKey.currentState?.value['search'] ?? '')
                                  .isEmpty
                              ? movieProvider.movies[index]
                              : movieProvider.searchResults[index];
                      return MovieCard(
                        movie: movie,
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    MovieDetailScreen(movie: movie))),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
