

import 'package:clean_architecture_posts_app/popular/data/models/movie_model.dart';
import 'package:clean_architecture_posts_app/favorite/data/data_source/favorite_locale_data_source.dart';
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';

class FavoriteRepoImpl extends FavoriteRepo{
  final FavoriteLocaleDataSource favoriteLocaleDataSource;

  FavoriteRepoImpl({required this.favoriteLocaleDataSource});

  @override
  bool checkMovieAvailable(int movieId) {
    return favoriteLocaleDataSource.checkMovieAvailable(movieId);
  }

  @override
  createMovie(Movie movie) {
    MovieModel model = MovieModel.fromJson(movie.toJson());
    return favoriteLocaleDataSource.createmovie(model);
  }

  @override
  deleteMovie(int movieId) {
    return favoriteLocaleDataSource.deleteMovie(movieId);
  }

  @override
  Movie getMovie(int movieId)  {
    return  favoriteLocaleDataSource.getMovie(movieId);
  }
  
  @override
  List<Movie> getAllMovie() {
    return favoriteLocaleDataSource.getAllMovies();
  }

 
}