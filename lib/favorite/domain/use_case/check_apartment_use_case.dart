
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';

class CheckMovieUseCase {

  final FavoriteRepo repository;

  CheckMovieUseCase(this.repository);

   call(int movieId) {
    return repository.checkMovieAvailable(movieId);
  }

}