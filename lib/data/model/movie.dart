import 'cast.dart';
import 'genre.dart';

class Movie {
  final String movieId;
  final String title;
  final String duration;
  final String language;
  final double rating;
  final String description;
  final String poster;
  final String thumbnail;
  final List<Cast> casts;
  final List<Genre> genres;
  final String imdbUrl;

  const Movie({
    required this.movieId,
    required this.title,
    required this.duration,
    required this.language,
    required this.rating,
    required this.description,
    required this.poster,
    required this.thumbnail,
    required this.casts,
    required this.genres,
    required this.imdbUrl
  });
}