import 'package:flutter/material.dart';
import 'package:movie_app/constants/app_colors.dart';
import 'package:movie_app/data/source/movie_data_source.dart';

import '../data/model/movie.dart';
import '../data/service/favorite_service.dart';
import '../widget/movie_card.dart';
import 'detail_movie_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Movie> _filteredFavorites = [];

  void _loadFavorites() {
    final favoriteIds = FavoriteService.getFavoriteIds();
    final favoriteMovies = movieList
        .where((movie) => favoriteIds.contains(movie.movieId))
        .toList();

    setState(() {
      _filteredFavorites = favoriteMovies;
    });
  }

  void _onSearchChanged() {
    _filterFavorites(_searchController.text);
  }

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _filterFavorites(String query) {
    final favoriteIds = FavoriteService.getFavoriteIds();
    final allFavorites = movieList.where((movie) => favoriteIds.contains(movie.movieId)).toList();

    if (query.isEmpty) {
      setState(() {
        _filteredFavorites = allFavorites;
      });
    } else {
      final filtered = allFavorites.where((movie) {
        return movie.title.toLowerCase().contains(query.toLowerCase());
      }).toList();

      setState(() {
        _filteredFavorites = filtered;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 800;
    final searchBarWidth = isDesktop ? screenWidth / 1.8 : screenWidth;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.onSurface,
        title: Center(
          child: SizedBox(
            width: searchBarWidth,
            child: TextField(
              controller: _searchController,
              onChanged: (value) => _filterFavorites(value),
              style: TextStyle(color: AppColors.onSurface),
              decoration: InputDecoration(
                hintText: 'Search Favorite...',
                prefixIcon: Icon(Icons.search, color: AppColors.onSurfaceVariant),
                contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                isDense: true,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
        centerTitle: false,
      ),
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            if (constraints.maxWidth <= 800) {
              return FavoriteMobileScreen(movieList: _filteredFavorites, mounted: mounted, loadFavorites: () => _loadFavorites());
            } else if(constraints.maxWidth <= 1200) {
              return FavoriteWebPageScreen(movieList: _filteredFavorites, gridCount: 2, mounted: mounted, loadFavorites: () => _loadFavorites());
            } else if(constraints.maxWidth <= 1480) {
              return FavoriteWebPageScreen(movieList: _filteredFavorites, gridCount: 3, mounted: mounted, loadFavorites: () => _loadFavorites());
            } else {
              return FavoriteWebPageScreen(movieList: _filteredFavorites, gridCount: 4, mounted: mounted, loadFavorites: () => _loadFavorites());
            }
          }),
    );
  }
}

class FavoriteWebPageScreen extends StatelessWidget {
  final List<Movie> movieList;
  final int gridCount;
  final bool mounted;
  final Function() loadFavorites;

  const FavoriteWebPageScreen({super.key, required this.movieList, required this.gridCount, required this.mounted, required this.loadFavorites});

  @override
  Widget build(BuildContext context) {
    return movieList.isEmpty ? Center( child: Text( 'Tidak ada film ditemukan', style: TextStyle(color: AppColors.onSurfaceVariant))) :
    GridView.count(
      crossAxisCount: gridCount,
      crossAxisSpacing: 2,
      mainAxisSpacing: 2,
      childAspectRatio: 16 / 5,
      padding: EdgeInsets.only(top: 12),
      children: movieList.map((movie) {
        return InkWell(
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
            );
            if (mounted) {
              loadFavorites();
            }
          },
          child: MovieCard(movie: movie),
        );
      }).toList(),
    );
  }
}

class FavoriteMobileScreen extends StatelessWidget {
  final List<Movie> movieList;
  final bool mounted;
  final Function() loadFavorites;

  const FavoriteMobileScreen({super.key, required this.movieList, required this.mounted, required this.loadFavorites});

  @override
  Widget build(BuildContext context) {
    return movieList.isEmpty ? Center( child: Text( 'Tidak ada film ditemukan', style: TextStyle(color: AppColors.onSurfaceVariant))) :
    ListView.builder(
      itemCount: movieList.length,
      itemBuilder: (context, index) {
        final movie = movieList[index];
        return InkWell(
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
            );
            if (mounted) {
              loadFavorites();
            }
          },
          child: MovieCard(movie: movie),
        );
      },
    );
  }


}