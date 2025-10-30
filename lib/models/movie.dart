class Movie {
  final int id;
  final String title;
  final String overview;
  final double voteAverage;
  final String posterPath;
  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.voteAverage,
    required this.posterPath,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'],
      overview: json['overview'],
      voteAverage: json['vote_average'],
      posterPath: json['poster_path'],
    );
  }

  Map<String, dynamic> toJson(i) {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'poster_path': posterPath,
      'vote_average': voteAverage,
    };
  }
}
