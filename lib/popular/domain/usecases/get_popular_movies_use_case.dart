import 'package:clean_architecture_posts_app/popular/domain/entities/movie_list.dart';
import 'package:clean_architecture_posts_app/popular/domain/repositories/popular_repository.dart';
import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

class GetPopularMoviesUseCase {
  final PopularRepository repository;

  GetPopularMoviesUseCase(this.repository);

  Future<Either<Failure, MoviesList >> call(int page) async {
    return await repository.getAllPopularMovies(page: page);
  }
}