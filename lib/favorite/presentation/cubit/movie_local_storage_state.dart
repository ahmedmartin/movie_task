part of 'movie_local_storage_cubit.dart';

class MovieLocalStorageState extends Equatable {
  const MovieLocalStorageState();

  @override
  List<Object> get props => [];
}

class MovieLocalStorageInitial extends MovieLocalStorageState {}

class AddMovieState extends MovieLocalStorageState{}

class DeleteMovieState extends MovieLocalStorageState{}

class CheckMovieState extends MovieLocalStorageState{
  final bool check;

  const CheckMovieState({required this.check});
}

class GetAllMovieState extends MovieLocalStorageState{
  final List<Movie> movies;

  const GetAllMovieState({required this.movies});
}

class GetMovieState extends MovieLocalStorageState{
  final Movie movie;

  const GetMovieState({required this.movie});
}

