import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
import 'package:clean_architecture_posts_app/popular/domain/repositories/popular_repository.dart';
import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

class GetPopularMovieUseCase {
  final PopularRepository repository;

  GetPopularMovieUseCase(this.repository);

  Future<Either<Failure, Movie >> call(int id) async {
    return await repository.getPopularMovieById(id: id);
  }
}