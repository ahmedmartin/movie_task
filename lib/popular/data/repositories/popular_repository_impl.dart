import 'package:clean_architecture_posts_app/popular/data/datasources/popular_remote_data_source.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie_list.dart';
import 'package:clean_architecture_posts_app/popular/domain/repositories/popular_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/network/network_info.dart';

class PopularRepositoryImpl implements PopularRepository {
  final PopularRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  PopularRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, MoviesList >> getAllPopularMovies({required int page}) async {
    if (await networkInfo.isConnected) {
    try {
      final result = await remoteDataSource.getAllPopularMovies(page: page);
      return Right(result);
    } on ServerException {
      return Left(ServerFailure());
    }
    }else{
      return Left(OfflineFailure());
    }
  }
  
  @override
  Future<Either<Failure, Movie>> getPopularMovieById({required int id}) async {
    if (await networkInfo.isConnected) {
    try {
      final result = await remoteDataSource.getPopularMovieById(id: id);
      return Right(result);
    } on ServerException {
      return Left(ServerFailure());
    }
    }else{
      return Left(OfflineFailure());
    }
  }
}
