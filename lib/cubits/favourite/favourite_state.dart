part of 'favourite_cubit.dart';

@immutable
sealed class FavouriteState {}

final class FavouriteInitial extends FavouriteState {}

final class FavouriteUpdated extends FavouriteState {
  final List<Movie> favourites;

  FavouriteUpdated(this.favourites);
}
