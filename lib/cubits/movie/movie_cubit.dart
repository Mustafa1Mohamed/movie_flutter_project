import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:movie_flutter_project/models/movie.dart';
import 'package:movie_flutter_project/repos/movie_repository.dart';

part 'movie_state.dart';

class MovieCubit extends Cubit<MovieState> {
  MovieCubit() : super(MovieInitial());

  Future<void> getPopularMovies({String? search}) async {
    try {
      emit(MovieLoading());
      final response = await MovieRepository().getPopularMovies(
      );
      emit(MovieLoaded(response.results));
    } catch (e) {
      emit(MovieError(e.toString()));
    }
  }

  Future<void> getTopRatedMovies({String? search}) async {
    try {
      emit(MovieLoading());
      final response = await MovieRepository().getTopRatedMovies(
      );
      emit(MovieLoaded(response.results));
    } catch (e) {
      emit(MovieError(e.toString()));
    }
  }

  Future<void> getNowPlayingMovies({String? search}) async {
    try {
      emit(MovieLoading());
      final response = await MovieRepository().getNowPlayingMovies(
      );
      emit(MovieLoaded(response.results));
    } catch (e) {
      emit(MovieError(e.toString()));
    }
  }

  Future<void> getUpcomingMovies({String? search}) async {
    try {
      emit(MovieLoading());
      final response = await MovieRepository().getUpcomingMovies(
      );
      emit(MovieLoaded(response.results));
    } catch (e) {
      emit(MovieError(e.toString()));
    }
  }

  Future<void> searchMovies(String query) async {
    try {
      emit(MovieLoading());
      final response = await MovieRepository().searchMovies(query);
      emit(MovieLoaded(response.results));
    } catch (e) {
      emit(MovieError("No movies found"));
    }
  }

  Future<void> getMovieDetails(int id) async {
    try {
      emit(MovieLoading());
      final movie = await MovieRepository().getMovieDetails(id);
      emit(MovieLoaded([movie]));
    } catch (e) {
      emit(MovieError(e.toString()));
    }
  }
}
