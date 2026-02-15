
import 'package:clean_architecture_posts_app/core/strings/api_urls.dart';
import 'package:clean_architecture_posts_app/popular/data/models/movie_model.dart';
import 'package:clean_architecture_posts_app/popular/data/models/movies_list_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../../core/error/exceptions.dart';

abstract class PopularRemoteDataSource {
  
  Future<MoviesListModel> getAllPopularMovies({required int page});

  Future<MovieModel> getPopularMovieById({required int id});
  
}

class PopularRemoteDataSourceImpl implements PopularRemoteDataSource {
  final Dio client;

  PopularRemoteDataSourceImpl({required this.client});
  
  @override
  Future<MoviesListModel> getAllPopularMovies({required int page}) async {
    try{
      final response = await client.get(PopularMoviesURL,queryParameters: {
    'api_key': dotenv.env['TMDB_API_KEY'],
    'page': page,
  });
    if (response.statusCode == 200) {
      return MoviesListModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
    }catch(e){
      debugPrint(e.toString());
      throw ServerException();
    }
  }
  
  @override
  Future<MovieModel> getPopularMovieById({required int id}) async {
     try{
      final response = await client.get(PopularMovieURL(id),queryParameters: {
    'api_key': dotenv.env['TMDB_API_KEY'],
  });
    if (response.statusCode == 200) {
      return MovieModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
    }catch(e){
      debugPrint(e.toString());
      throw ServerException();
    }
  }

}
