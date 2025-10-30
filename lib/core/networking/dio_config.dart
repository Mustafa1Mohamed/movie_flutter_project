class DioConfig {
  DioConfig._();
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String apiKey = '29cf44b93ca83bf48d9356395476f7ad';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
  static const String language = 'en-US';
  static const String nowPlayingMovies = '/movie/now_playing';
  static const String popularMovies = '/movie/popular';
  static const String topRatedMovies = '/movie/top_rated';
  static const String upcomingMovies = '/movie/upcoming';
  static const String movieDetails = '/movie/{movie_id}';
  static const String movieCredits = '/movie/{movie_id}/credits';

  static const String genres = '/genre/movie/list';
}
