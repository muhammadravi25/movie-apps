import 'package:hive/hive.dart';
import '../model/favorite_movie.dart';

class FavoriteService {
  static final Box<FavoriteMovie> _box = Hive.box<FavoriteMovie>('favorites');

  static Future<void> add(String movieId) async {
    await _box.put(movieId, FavoriteMovie(movieId));
  }

  static Future<void> remove(String movieId) async {
    await _box.delete(movieId);
  }

  static bool contains(String movieId) {
    return _box.containsKey(movieId);
  }

  static List<String> getFavoriteIds() {
    return _box.keys.cast<String>().toList();
  }
}