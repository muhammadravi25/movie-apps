import 'package:flutter/material.dart';
import 'package:movie_app/constants/app_colors.dart';
import 'package:movie_app/data/source/movie_data_source.dart';
import 'package:movie_app/widget/movie_card.dart';
import '../data/model/movie.dart';
import 'detail_movie_screen.dart';

class MovieScreen extends StatefulWidget {
  final bool isPopular;
  final String? selectedGenre;

  const MovieScreen({
    super.key,
    this.isPopular = false,
    this.selectedGenre
  });

  @override
  State<MovieScreen> createState() => _MovieScreenState();
}

class _MovieScreenState extends State<MovieScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Movie> _filteredMovies = [];

  @override
  void initState() {
    super.initState();
    _applyFilters(null);
  }
  @override
  void didUpdateWidget(covariant MovieScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedGenre != oldWidget.selectedGenre ||
        widget.isPopular != oldWidget.isPopular) {
      _applyFilters(_searchController.text);
    }
  }

  void _applyFilters(String? searchQuery) {

    List<Movie> movies = List.from(movieList);

    if (widget.selectedGenre != null) {
      movies = movies.where((movie) =>
          movie.genres.any((genre) => genre.name == widget.selectedGenre)
      ).toList();
    }

    if (widget.isPopular) {
      movies.sort((a, b) => b.rating.compareTo(a.rating));
    }

    if (searchQuery != null && searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      movies = movies.where((movie) {
        return movie.title.toLowerCase().contains(query);
      }).toList();
    }
    setState(() {
      _filteredMovies = movies;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String getHeaderText() {
      final searchQuery = _searchController.text;

      if (searchQuery.isNotEmpty) {
        return 'Search: "$searchQuery"';
      }

      if (widget.selectedGenre != null) {
        return 'Movie Category: ${widget.selectedGenre}';
      }

      if (widget.isPopular) {
        return 'Based: Popular';
      }

      return 'All Movies';
    }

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
              style: TextStyle(color: AppColors.onSurface),
              decoration: InputDecoration(
                hintText: 'Search Movie...',
                prefixIcon: Icon(Icons.search),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 16,
                ),
                isDense: true,
                filled: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none
                ),
              ),
              onChanged: (value) {
                _applyFilters(value);
              },
            ),
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Text(
              getHeaderText(),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.onSurface,
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  if (constraints.maxWidth <= 800) {
                    return MovieMobileScreen(movieList: _filteredMovies);
                  } else if(constraints.maxWidth <= 1200) {
                    return MovieWebPageScreen(movieList: _filteredMovies, gridCount: 2);
                  } else if(constraints.maxWidth <= 1480) {
                    return MovieWebPageScreen(movieList: _filteredMovies, gridCount: 3);
                  } else {
                    return MovieWebPageScreen(movieList: _filteredMovies, gridCount: 4);
                  }
                }),
          ),
        ],
      ) ,
    );
  }
}

class MovieWebPageScreen extends StatelessWidget {
  final List<Movie> movieList;
  final int gridCount;

  const MovieWebPageScreen({super.key, required this.movieList, required this.gridCount});

  @override
  Widget build(BuildContext context) {
      return movieList.isEmpty ? Center( child: Text( 'Tidak ada film ditemukan', style: TextStyle(color: AppColors.onSurfaceVariant))) :
      GridView.count(
        crossAxisCount: gridCount,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
        childAspectRatio: 16 / 5,
      children: movieList.map((movie) {
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
            );
          },
          child: MovieCard(movie: movie),
        );
      }).toList(),
    );
  }
}

class MovieMobileScreen extends StatelessWidget {
  final List<Movie> movieList;

  const MovieMobileScreen({super.key, required this.movieList});

  @override
  Widget build(BuildContext context) {
    return movieList.isEmpty ? Center( child: Text( 'Tidak ada film ditemukan', style: TextStyle(color: AppColors.onSurfaceVariant))) :
    ListView.builder(
      itemCount: movieList.length,
      itemBuilder: (context, index) {
        final movie = movieList[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
            );
          },
          child: MovieCard(movie: movie),
        );
      },
    );
  }
  
  
}