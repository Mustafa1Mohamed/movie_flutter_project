import 'package:movie_flutter_project/models/movie.dart';

class MovieResponse {
  final List<Movie> results;

  MovieResponse({
    required this.results,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) {
    return MovieResponse(
      results: (json['results'] as List<dynamic>? ?? []).map((movie) => Movie.fromJson(movie as Map<String, dynamic>)).toList(),
    );
  }
}