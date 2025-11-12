import 'package:flutter/material.dart';
import 'package:movie_app/constants/app_colors.dart';
import 'package:movie_app/data/model/movie.dart';
import 'package:movie_app/widget/favorite_button.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;
  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > 800) {
            return MovieDetailWebPage(movie: movie);
          } else {
            return MovieDetailMobilePage(movie: movie);
          }
        }
    );
  }
}

class MovieDetailWebPage extends StatefulWidget {
  final Movie movie;
  const MovieDetailWebPage({super.key, required this.movie});

  @override
  _MovieDetailWebPageState createState() => _MovieDetailWebPageState();
}

class _MovieDetailWebPageState extends State<MovieDetailWebPage> {
  final _scrollCastController = ScrollController();
  final _scrollGenreController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 4,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        widget.movie.thumbnail,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Color.fromRGBO(0,0,0,0.9),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 6,
                child: Container(
                  color: Colors.black,
                ),
              ),
            ],
          ),
          SingleChildScrollView(
            child: ConstrainedBox(
            constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Center(
            child: SizedBox(
              width: 1200,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.20),
                  Container(
                    margin: const EdgeInsets.only(bottom: 32, left: 16, right: 16),
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromRGBO(0,0,0,0.4),
                          blurRadius: 20,
                          offset: const Offset(0, -8),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 1,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              widget.movie.poster,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          flex: screenWidth <= 940 ? 1 : 2,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.movie.title,
                                style: TextStyle(
                                  fontSize: screenWidth <= 1200 ? 24 : 32,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              SizedBox(height: screenWidth <= 1200 ? 8 : 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    children: [
                                      Text(
                                        'Length',
                                        style: TextStyle(
                                          color: AppColors.onSurfaceVariant,
                                          fontSize: screenWidth <= 1200 ? 13 : 16,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        widget.movie.duration,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: screenWidth <= 1200 ? 13 : 16,
                                            fontWeight: FontWeight.bold
                                        ),
                                      )
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        'Language',
                                        style: TextStyle(
                                          color: AppColors.onSurfaceVariant,
                                          fontSize: screenWidth <= 1200 ? 13 : 16,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        widget.movie.language,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: screenWidth <= 1200 ? 13 : 16,
                                            fontWeight: FontWeight.bold
                                        ),
                                      )
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          'Rating',
                                          style: TextStyle(
                                            color: AppColors.onSurfaceVariant,
                                            fontSize: screenWidth <= 1200 ? 13 : 16,
                                          )
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        '${widget.movie.rating}/10',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: screenWidth <= 1200 ? 13 : 16,
                                            fontWeight: FontWeight.bold
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 1),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Scrollbar(
                                  controller: _scrollGenreController,
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 16),
                                    child:  SizedBox(
                                      height: screenWidth <= 1200 ? 28 : 32,
                                      child: ListView(
                                        controller: _scrollGenreController,
                                        scrollDirection: Axis.horizontal,
                                        shrinkWrap: true,
                                        children: widget.movie.genres.map((genre) {
                                          return Container(
                                            margin: const EdgeInsets.only(right: 16),
                                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 7),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Text(
                                              genre.name,
                                              style:  TextStyle(
                                                color: AppColors.surfaceContainer,
                                                fontSize: screenWidth <= 1200 ? 11 : 13,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  )
                              ),
                              const SizedBox(height: 0),
                              Text(
                                'Description',
                                style: TextStyle(
                                  fontSize: screenWidth <= 1200 ? 14 : 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              SizedBox(height: screenWidth <= 1200 ? 4 : 8 ),
                              Text(
                                widget.movie.description,
                                style: TextStyle(
                                    color: AppColors.onSurfaceVariant,
                                    height: 1.5,
                                    fontSize: screenWidth <= 1200 ? 12 : 14
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Cast',
                                style: TextStyle(
                                  fontSize: screenWidth <= 1200 ? 14 : 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              SizedBox(height: screenWidth <= 1200 ? 4 : 8 ),
                              Scrollbar(
                                controller: _scrollCastController,
                                child: Container(
                                  margin: const EdgeInsets.all(0.0),
                                  child: SizedBox(
                                    height: 150,
                                    child: ListView(
                                      controller: _scrollCastController,
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      children: widget.movie.casts.map((cast) {
                                        return SizedBox(
                                          width: screenWidth <= 1200 ? 100 : 120,
                                          child: Card(
                                            color: Colors.transparent,
                                            shadowColor: Colors.transparent,
                                            margin: EdgeInsets.only(right: screenWidth <= 1200 ? 12 : 20),
                                            elevation: 0,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: <Widget>[
                                                ClipRRect(
                                                  borderRadius: BorderRadius.circular(10),
                                                  child: Image.asset(
                                                    cast.imageProfile,
                                                    height: screenWidth <= 1200 ? 80 : 100,
                                                    width: double.infinity,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(top: 8),
                                                  child: Text(
                                                    cast.name,
                                                    textAlign: TextAlign.start,
                                                    style: TextStyle(
                                                        fontSize: screenWidth <= 1200 ? 12 : 14,
                                                        color: AppColors.onSurface
                                                    ),
                                                    maxLines: 3,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: screenWidth <= 1200 ? 14 : 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        try {
                                          final Uri url = Uri.parse(widget.movie.imdbUrl);
                                          final bool launched = await launchUrl(url);

                                          if (context.mounted) {
                                            if (!launched) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(content: Text('Gagal membuka browser')),
                                              );
                                            }
                                          }
                                        } catch (e) {
                                          if (context.mounted) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text('Error: $e')),
                                            );
                                          }
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.accent,
                                        foregroundColor: AppColors.primary,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        padding: const EdgeInsets.symmetric(vertical: 18),
                                      ),
                                      child: const Text(
                                          'Watch Now',
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.surface,
                                              fontSize: 14
                                          )),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  SizedBox(
                                    width: 48,
                                    height: 48,
                                    child: FavoriteButton(movie: widget.movie),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
              ),
            ),
          ),
          Positioned(
            top: 20,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Color.fromRGBO(0,0,0,0.5),
              radius: 20,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                padding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _scrollCastController.dispose();
    _scrollGenreController.dispose();
    super.dispose();
  }
}

class MovieDetailMobilePage extends StatelessWidget {
  final Movie movie;

  const MovieDetailMobilePage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 4,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        movie.thumbnail,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Color.fromRGBO(0,0,0,0.9),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 6,
                child: Container(
                  color: Colors.black,
                ),
              ),
            ],
          ),
          SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.20),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromRGBO(0, 0, 0, 0.4),
                            blurRadius: 20,
                            offset: const Offset(0, -8),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            movie.title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Text('Length',
                                      style: TextStyle(
                                          color: AppColors.onSurfaceVariant)),
                                  const SizedBox(height: 2),
                                  Text(
                                    movie.duration,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                ],
                              ),
                              Column(
                                children: [
                                  Text('Language',
                                      style: TextStyle(
                                          color: AppColors.onSurfaceVariant)),
                                  const SizedBox(height: 2),
                                  Text(
                                    movie.language,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Rating',
                                      style: TextStyle(
                                          color: AppColors.onSurfaceVariant)),
                                  Text(
                                    '${movie.rating}/10',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 27,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              children: movie.genres.map((genre) {
                                return Container(
                                  margin: const EdgeInsets.only(right: 8),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    genre.name,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Description',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            movie.description,
                            style: TextStyle(
                              color: AppColors.onSurfaceVariant,
                              height: 1.5,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Cast',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 100,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              children: movie.casts.map((cast) {
                                return SizedBox(
                                  width: 70,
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
                                            cast.imageProfile,
                                            height: 60,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(0.0),
                                          child: Text(
                                            cast.name,
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                                fontSize: 11,
                                                color: AppColors.onSurface),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () async {
                                    try {
                                      final Uri url = Uri.parse(movie.imdbUrl);
                                      final bool launched = await launchUrl(url);

                                      if (context.mounted && !launched) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                              content: Text('Gagal membuka browser')),
                                        );
                                      }
                                    } catch (e) {
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Error: $e')),
                                        );
                                      }
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.accent,
                                    foregroundColor: AppColors.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  child: const Text(
                                    'Watch Now',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.surface,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              SizedBox(
                                width: 48,
                                height: 48,
                                child: FavoriteButton(movie: movie),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 40,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Color.fromRGBO(0,0,0,0.5),
              radius: 20,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                padding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

