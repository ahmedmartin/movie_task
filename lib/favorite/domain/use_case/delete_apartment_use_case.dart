
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';

class DeleteMovieUseCase {

  final FavoriteRepo repository;

  DeleteMovieUseCase(this.repository);

   call(int movieId) {
    return  repository.deleteMovie(movieId);
  }

}