import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../data/model/movie.dart';
import '../data/service/favorite_service.dart';

class FavoriteButton extends StatefulWidget {
  final Movie movie;

  const FavoriteButton({super.key, required this.movie});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = FavoriteService.contains(widget.movie.movieId);
  }

  void _toggleFavorite() {
    setState(() {
      if (_isFavorite) {
        FavoriteService.remove(widget.movie.movieId);
        _isFavorite = false;
      } else {
        FavoriteService.add(widget.movie.movieId);
        _isFavorite = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: IconButton(
        onPressed: _toggleFavorite,
        icon: Icon(
          _isFavorite ? Icons.favorite : Icons.favorite_border,
          color: _isFavorite ? Colors.red : AppColors.onSurface,
          size: 32,
        ),
        splashRadius: 24,
      ),
    );
  }
}