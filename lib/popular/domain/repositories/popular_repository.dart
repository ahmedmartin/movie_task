
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie_list.dart';
import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';

abstract class PopularRepository {

  Future<Either<Failure, MoviesList >> getAllPopularMovies({required int page});

  Future<Either<Failure, Movie >>getPopularMovieById({required int id});

}
