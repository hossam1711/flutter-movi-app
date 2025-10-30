import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/resources/app_theme.dart';
import 'providers/theme_provider.dart';
import 'screens/home_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/movie_detail_screen.dart';
import 'widgets/bottom_nav_bar.dart';
import 'screens/contact_us_screen.dart';
import 'models/movie.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'ProMove',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          home: const MainScreen(),
          // details route
          routes: {
            '/movie_detail': (context) {
              final movie = ModalRoute.of(context)!.settings.arguments as Movie;
              return MovieDetailScreen(movie: movie);
            },
          },
        );
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    FavoritesScreen(),
    ChatScreen(),
    ContactUsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}