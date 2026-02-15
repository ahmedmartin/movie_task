

import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';

class AddMovieUseCase {

  final FavoriteRepo repository;

  AddMovieUseCase(this.repository);

   call(Movie movie) {
    return  repository.createMovie(movie);
  }

}