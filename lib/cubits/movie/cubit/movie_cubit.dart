import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'movie_state.dart';

class MovieCubitCubit extends Cubit<MovieCubitState> {
  MovieCubitCubit() : super(MovieCubitInitial());
}
