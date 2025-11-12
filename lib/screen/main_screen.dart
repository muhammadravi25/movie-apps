import 'package:flutter/material.dart';
import 'package:movie_app/screen/home_screen.dart';
import 'package:movie_app/screen/movie_screen.dart';
import 'package:movie_app/screen/favorite_screen.dart';
import '../constants/app_colors.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  String? _selectedGenre;
  bool _isPopular = false;

  void _onGenreSelected(String genre) {
    setState(() {
      _currentIndex = 1;
      _selectedGenre = genre;
      _isPopular = false;
    });
  }

  void _onSearchTapped() {
    setState(() {
      _currentIndex = 1;
      _selectedGenre = null;
      _isPopular = false;
    });
  }

  void _onBasedPopular() {
    setState(() {
      _isPopular = true;
      _currentIndex = 1;
      _selectedGenre = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (BuildContext context, BoxConstraints constraints) {
      if (constraints.maxWidth <= 600) {
        return _buildMobileLayout();
      } else if (constraints.maxWidth <= 1200) {
        return _buildDesktopLayout();
      } else {
        return _buildDesktopLayout();
      }
    });
  }

  Widget _buildMobileLayout() {
    return Scaffold(
      body: _getCurrentScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
            if (index == 1) {
              _selectedGenre = null;
              _isPopular = false;
            }
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        backgroundColor: AppColors.surfaceContainer,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: 'Movie',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
        ],
      ),
    );
  }

  Widget _getCurrentScreen() {
    switch (_currentIndex) {
      case 0:
        return HomeScreen(
          onSearchTapped: _onSearchTapped,
          onGenreSelected: _onGenreSelected,
          onBasedPopular: _onBasedPopular,
        );
      case 1:
        return MovieScreen(
          isPopular: _isPopular,
          selectedGenre: _selectedGenre,
        );
      case 2:
        return const FavoriteScreen();
      default:
        return HomeScreen(
          onSearchTapped: _onSearchTapped,
          onGenreSelected: _onGenreSelected,
          onBasedPopular: _onBasedPopular,
        );
    }
  }

  Widget _buildDesktopLayout() {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(72),
        child: Container(
          color: Colors.transparent,
          child: AppBar(
            title: const Text(
              'CineMatch',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: AppColors.primary,
              ),
            ),
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            centerTitle: false,
            elevation: 0,
            toolbarHeight: 72,
            automaticallyImplyLeading: false,
            actions: [
              _buildDesktopNavItem('Home', Icons.home, 0),
              _buildDesktopNavItem('Movies', Icons.movie, 1),
              _buildDesktopNavItem('Favorite', Icons.favorite, 2),
              const SizedBox(width: 24),
            ],
          ),
        ),
      ),
      body: _getCurrentScreen(),
    );
  }

  Widget _buildDesktopNavItem(String label, IconData icon, int index) {
    final isSelected = _currentIndex == index;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _currentIndex = index;
            if (index == 1) {
              _selectedGenre = null;
              _isPopular = false;
            }
          });
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color: isSelected ? AppColors.accent : Colors.white70,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? AppColors.accent : Colors.white70,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}