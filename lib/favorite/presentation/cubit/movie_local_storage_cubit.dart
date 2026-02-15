import 'package:bloc/bloc.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/add_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/check_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/delete_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/get_all_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/get_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
import 'package:equatable/equatable.dart';

part 'movie_local_storage_state.dart';

class MovieLocalStorageCubit extends Cubit<MovieLocalStorageState> {

  final GetAllMovieUseCase getAllMoviesUseCase;
  final GetMovieUseCase getMovieUseCase;
  final CheckMovieUseCase checkMovieUseCase;
  final DeleteMovieUseCase deleteMovieUseCase;
  final AddMovieUseCase addMovieUseCase;
  MovieLocalStorageCubit({required this.getAllMoviesUseCase,required this.getMovieUseCase,required this.checkMovieUseCase,required this.deleteMovieUseCase,required this.addMovieUseCase}) : super(MovieLocalStorageInitial());


   getAllMovies(){
    emit(MovieLocalStorageInitial());
    emit(GetAllMovieState(movies: getAllMoviesUseCase.call()));
    
  }

   getMovie(int movieId){
    emit(MovieLocalStorageInitial());
    emit(GetMovieState(movie: getMovieUseCase.call(movieId))) ;
  }

  deleteMovie(int movieId){
    emit(MovieLocalStorageInitial());
    deleteMovieUseCase.call(movieId);
    emit(DeleteMovieState());

    // Future.delayed(Duration(milliseconds: 50),() {
    //   getAllMovies();
    // },);
    
  }

  checkMovie(int movieId){
    emit(MovieLocalStorageInitial());
    emit(CheckMovieState(check: checkMovieUseCase.call(movieId))) ;
  }

  addMovie(Movie movie){
    emit(MovieLocalStorageInitial());
    addMovieUseCase.call(movie);
    emit(AddMovieState());

    // Future.delayed(Duration(milliseconds: 50),() {
    //   getAllMovies();
    // },);
  }
}


