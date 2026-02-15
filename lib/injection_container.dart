import 'package:clean_architecture_posts_app/favorite/presentation/cubit/movie_local_storage_cubit.dart';
import 'package:clean_architecture_posts_app/popular/data/datasources/popular_remote_data_source.dart';
import 'package:clean_architecture_posts_app/popular/data/repositories/popular_repository_impl.dart';
// import 'package:clean_architecture_posts_app/popular/domain/entities/compund.dart';
import 'package:clean_architecture_posts_app/popular/domain/repositories/popular_repository.dart';
import 'package:clean_architecture_posts_app/popular/domain/usecases/get_popular_movie_use_case.dart';
// import 'package:clean_architecture_posts_app/popular/domain/usecases/get_all_areas_use_case.dart';
// import 'package:clean_architecture_posts_app/popular/domain/usecases/get_all_compounds_use_case.dart';
// import 'package:clean_architecture_posts_app/popular/domain/usecases/get_all_filters_use_case.dart';
import 'package:clean_architecture_posts_app/popular/domain/usecases/get_popular_movies_use_case.dart';
// import 'package:clean_architecture_posts_app/popular/domain/usecases/get_search_result_use_case.dart';
// import 'package:clean_architecture_posts_app/popular/presentation/bloc/area/area_cubit.dart';
// import 'package:clean_architecture_posts_app/popular/presentation/bloc/compound/compound_cubit.dart';
// import 'package:clean_architecture_posts_app/popular/presentation/bloc/filter/filter_cubit.dart';
import 'package:clean_architecture_posts_app/popular/presentation/bloc/popular/popular_bloc.dart';
import 'package:clean_architecture_posts_app/favorite/data/data_source/favorite_locale_data_source.dart';
import 'package:clean_architecture_posts_app/favorite/data/repository/favorite_repo_impl.dart';
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/add_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/check_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/delete_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/get_all_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/get_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/popular/presentation/bloc/popular_details/popular_details_cubit.dart';
// import 'package:clean_architecture_posts_app/favorite/presentation/cubit/apartment_local_storage_cubit.dart';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/network/network_info.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

final sl = GetIt.instance;

Future<void> init() async {
//! Features - posts

// Bloc

  sl.registerFactory(() => PopularBloc(popularMoviesUseCase: sl()));
  sl.registerFactory(() => PopularDetailsCubit(popularMovieUseCase: sl()));

  sl.registerFactory(() => MovieLocalStorageCubit(
        addMovieUseCase: sl(),
        checkMovieUseCase: sl(),
        deleteMovieUseCase: sl(),
        getAllMoviesUseCase: sl(),
        getMovieUseCase: sl(),
      ));

// Usecases


  sl.registerLazySingleton(() => GetPopularMoviesUseCase(sl()));
  sl.registerLazySingleton(() => GetPopularMovieUseCase(sl()));

  sl.registerLazySingleton(() => AddMovieUseCase(sl()));
  sl.registerLazySingleton(() => DeleteMovieUseCase(sl()));
  sl.registerLazySingleton(() => CheckMovieUseCase(sl()));
  sl.registerLazySingleton(() => GetAllMovieUseCase(sl()));
  sl.registerLazySingleton(() => GetMovieUseCase(sl()));

// Repository

  sl.registerLazySingleton<PopularRepository>(
      () => PopularRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()));
  sl.registerLazySingleton<FavoriteRepo>(
      () => FavoriteRepoImpl(favoriteLocaleDataSource: sl()));

// Datasources

  sl.registerLazySingleton<PopularRemoteDataSource>(
      () => PopularRemoteDataSourceImpl(client: sl()));

  sl.registerLazySingleton<FavoriteLocaleDataSource>(
      () => FavoriteLocaleDataSourceImp(movieBox: sl()));


//! Core

  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

 
final movieBox = await Hive.openBox('Movie_Key');
  sl.registerLazySingleton(()  => movieBox);

  final dio = Dio();
  dio.interceptors.add(
    LogInterceptor(
      request: true,
      requestBody: true,
      responseBody: true,
      responseHeader: true,
      error: true,
    ),
  );

  sl.registerLazySingleton(() => dio);
  sl.registerLazySingleton(() => InternetConnectionChecker());
}



