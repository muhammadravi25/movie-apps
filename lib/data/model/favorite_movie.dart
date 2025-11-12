import 'package:hive/hive.dart';

part 'favorite_movie.g.dart';

@HiveType(typeId: 1)
class FavoriteMovie extends HiveObject {
  @HiveField(0)
  String movieId;

  FavoriteMovie(this.movieId);
}