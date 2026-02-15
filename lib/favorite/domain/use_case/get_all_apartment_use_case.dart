import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';

class GetAllMovieUseCase {

  final FavoriteRepo repository;

  GetAllMovieUseCase(this.repository);

   List<Movie> call()  {
    return  repository.getAllMovie();
  }

}