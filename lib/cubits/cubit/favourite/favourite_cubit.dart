import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:movie_flutter_project/cubits/favourite/favourite_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:movie_flutter_project/models/movie.dart';

class FavouriteCubit extends Cubit<FavouriteState> {
  FavouriteCubit() : super(FavouriteInitial()) {
    loadFavourites();
  }

  final List<Movie> _favourites = [];

  void toggleFavourite(Movie movie) async {
    final isFavourite = _favourites.any((m) => m.id == movie.id);

    if (isFavourite) {
      _favourites.removeWhere((m) => m.id == movie.id);
    } else {
      _favourites.add(movie);
    }

    emit(FavouriteUpdated(List<Movie>.from(_favourites)));

    await saveFavourites();
  }

  bool isFavourite(int movieId) {
    return _favourites.any((m) => m.id == movieId);
  }

  List<Movie> get favourites => List.unmodifiable(_favourites);

  
  Future<void> saveFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_favourites.map((m) => m.toJson(true)).toList());
    await prefs.setString('favourites', encoded);
  }


  Future<void> loadFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('favourites');
    if (jsonString != null) {
      final decoded = jsonDecode(jsonString) as List;
      _favourites
        ..clear()
        ..addAll(decoded.map((m) => Movie.fromJson(m)).toList());
      emit(FavouriteUpdated(List<Movie>.from(_favourites)));
    }
  }
}
