import 'package:dio/dio.dart';
import 'package:movie_flutter_project/models/movie.dart';
import 'package:movie_flutter_project/models/movie_response.dart';

class MovieRepository {
  final String baseUrl = 'https://api.themoviedb.org/3';
  final String apiKey = '29cf44b93ca83bf48d9356395476f7ad';
  final Dio _dio = Dio();

  Future<MovieResponse> getNowPlayingMovies() async {
    final url =
        '$baseUrl/movie/now_playing?api_key=$apiKey&language=en-US&page=1';
    final response = await _dio.get(url);
    return MovieResponse.fromJson(response.data);
  }

  Future<MovieResponse> getPopularMovies() async {
    final url = '$baseUrl/movie/popular?api_key=$apiKey&language=en-US&page=1';
    final response = await _dio.get(url);
    return MovieResponse.fromJson(response.data);
  }

  Future<MovieResponse> getTopRatedMovies() async {
    final url =
        '$baseUrl/movie/top_rated?api_key=$apiKey&language=en-US&page=1';
    final response = await _dio.get(url);
    return MovieResponse.fromJson(response.data);
  }

  Future<MovieResponse> getUpcomingMovies() async {
    final url = '$baseUrl/movie/upcoming?api_key=$apiKey&language=en-US&page=1';
    final response = await _dio.get(url);
    return MovieResponse.fromJson(response.data);
  }

  Future<MovieResponse> searchMovies(String query) async {
    final url =
        '$baseUrl/search/movie?api_key=$apiKey&language=en-US&query=$query&page=1';
    final response = await _dio.get(url);
    return MovieResponse.fromJson(response.data);
  }

  Future<Movie> getMovieDetails(int id) async {
    final url = '$baseUrl/movie/$id?api_key=$apiKey&language=en-US';
    final response = await _dio.get(url);
    return Movie.fromJson(response.data);
  }
}
