import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';

class MoviesList {
  int page;
  List<Movie> results;
  int totalPages;
  int totalResults;

  MoviesList(
      {required this.page,
      required this.results,
      required this.totalPages,
      required this.totalResults});
}
