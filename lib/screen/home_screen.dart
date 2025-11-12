import 'package:flutter/material.dart';
import 'package:movie_app/constants/app_colors.dart';
import 'package:movie_app/data/source/genre_data_source.dart';
import 'package:movie_app/data/source/movie_data_source.dart';
import 'package:movie_app/screen/detail_movie_screen.dart';
import 'package:movie_app/widget/movie_card.dart';

import '../data/model/movie.dart';

class HomeScreen extends StatelessWidget{
  final Function() onSearchTapped;
  final Function(String) onGenreSelected;
  final Function() onBasedPopular;

  const HomeScreen({super.key, required this.onSearchTapped, required this.onGenreSelected, required this.onBasedPopular});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final topMovies = movieList
        .toList()..sort((a, b) => b.rating.compareTo(a.rating))..toList();
    return Scaffold(
      appBar: screenWidth >= 600 ? null : AppBar(
        title: const Text(
          'CineMatch',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            if (constraints.maxWidth <= 800) {
              return HomeMobileScreen(topMovies: topMovies, onBasedPopular: onBasedPopular, onGenreSelected: onGenreSelected, onSearchTapped: onSearchTapped);
            } else if(constraints.maxWidth <= 1200) {
              return HomeWebPageScreen(topMovies: topMovies, onBasedPopular: onBasedPopular, onGenreSelected: onGenreSelected, onSearchTapped: onSearchTapped, gridCount: 2);
            } else if(constraints.maxWidth <= 1480) {
              return HomeWebPageScreen(topMovies: topMovies, onBasedPopular: onBasedPopular, onGenreSelected: onGenreSelected, onSearchTapped: onSearchTapped, gridCount: 3);
            } else {
              return HomeWebPageScreen(topMovies: topMovies, onBasedPopular: onBasedPopular, onGenreSelected: onGenreSelected, onSearchTapped: onSearchTapped, gridCount: 4);
            }
          }),
    );
  }
}

class HomeWebPageScreen extends StatefulWidget {
  final List<Movie> topMovies;
  final Function() onSearchTapped;
  final Function(String) onGenreSelected;
  final Function() onBasedPopular;
  final int gridCount;

  const HomeWebPageScreen({super.key, required this.topMovies, required this.onSearchTapped, required this.onGenreSelected, required this.onBasedPopular, required this.gridCount});

  @override
  _HomeWebPageState createState() => _HomeWebPageState();
}

class _HomeWebPageState extends State<HomeWebPageScreen> {
  final _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 800;
    final searchBarWidth = isDesktop ? screenWidth / 1.8 : screenWidth;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Center(
            child: SizedBox(
              width: searchBarWidth,
              child: InkWell(
                onTap: widget.onSearchTapped,
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: AppColors.onSurfaceVariant, size: 18),
                      const SizedBox(width: 12),
                      const Text(
                        'Search Movie...',
                        style: TextStyle(
                          color: AppColors.onSurfaceVariant,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
            child: const Text(
              'Category',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Scrollbar(
            controller: _scrollController,
            child: Container(
              margin: const EdgeInsets.fromLTRB(12.0, 8.0, 16.0, 8.0),
              child: SizedBox(
                height: 160,
                child: ListView(
                  controller: _scrollController,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(right: 10),
                  shrinkWrap: true,
                  children: genreList.map((genre) {
                    return InkWell(
                      onTap: () => widget.onGenreSelected(genre.name),
                      child: SizedBox(
                        width: 130,
                        child: Card(
                          color: Colors.transparent,
                          shadowColor: Colors.transparent,
                          elevation: 0,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: <Widget>[
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(
                                  genre.imageAsset,
                                  height: 120,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  genre.name,
                                  textAlign: TextAlign.start,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 14, color: AppColors.onSurface),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(12.0, 0, 12.0, 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Popular',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                InkWell(
                    onTap: widget.onBasedPopular,
                    child: Text(
                      'See All',
                      style: const TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary
                      ),
                    )
                ),
              ],
            ),
          ),
          Column(
            children: [
              GridView.count(
                crossAxisCount: widget.gridCount,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
                childAspectRatio: 16 / 5,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: widget.topMovies.asMap().entries.map((entry) {
                  final movie = entry.value;
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
                      );
                    },
                    child: MovieCard(movie: movie),
                  );
                }).take(4).toList(),
              ),
            ],
          ),

        ],
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

}

class HomeMobileScreen extends StatelessWidget {
  final List<Movie> topMovies;
  final Function() onSearchTapped;
  final Function(String) onGenreSelected;
  final Function() onBasedPopular;

  const HomeMobileScreen({super.key, required this.topMovies, required this.onSearchTapped, required this.onGenreSelected, required this.onBasedPopular});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
            child: InkWell(
              onTap: onSearchTapped,
              borderRadius: BorderRadius.circular(30),
              child: Container(
                height: 50,
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: AppColors.onSurfaceVariant, size: 18),
                    const SizedBox(width: 12),
                    const Text(
                      'Search Movie...',
                      style: TextStyle(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
            child: const Text(
              'Category',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
            child: SizedBox(
              height: 130,
              child: ListView(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                children: genreList.map((genre) {
                  return InkWell(
                    onTap: () => onGenreSelected(genre.name),
                    child: SizedBox(
                      width: 100,
                      child: Card(
                        color: Colors.transparent,
                        shadowColor: Colors.transparent,
                        elevation: 0,
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: <Widget>[
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                genre.imageAsset,
                                height: 90,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text(
                                genre.name,
                                textAlign: TextAlign.start,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12, color: AppColors.onSurface),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(12.0, 0, 12.0, 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Popular',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                InkWell(
                    onTap: onBasedPopular,
                    child: Text(
                      'See All',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary
                      ),
                    )
                ),
              ],
            ),
          ),
          Column(
            children: topMovies.asMap().entries.map((entry) {
              final movie = entry.value;
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
                  );
                },
                child: MovieCard(movie: movie),
              );
            }).take(3).toList(),
          ),
        ],
      ),
    );
  }
}
