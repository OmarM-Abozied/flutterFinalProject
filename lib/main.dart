
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/movie_provider.dart';
import 'providers/favorites_provider.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AuthProvider()),
      ChangeNotifierProvider(create: (_) => MovieProvider()),
      ChangeNotifierProvider(create: (_) => FavoritesProvider()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movie Explorer',
      theme: ThemeData(
          primarySwatch: MaterialColor(
        0xFF024275,
        <int, Color>{
          50: Color(0xFF024275),
          100: Color(0xFF024275),
          200: Color(0xFF024275),
          300: Color(0xFF024275),
          400: Color(0xFF024275),
          500: Color(0xFF024275),
          600: Color(0xFF024275),
          700: Color(0xFF024275),
          800: Color(0xFF024275),
          900: Color(0xFF024275),
        },
      )),
      home: const SplashScreen(),
    );
  }
}
