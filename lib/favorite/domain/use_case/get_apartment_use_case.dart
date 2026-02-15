
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';

class GetMovieUseCase {

  final FavoriteRepo repository;

  GetMovieUseCase(this.repository);

   Movie call(int movieId)  {
    return  repository.getMovie(movieId);
  }

}