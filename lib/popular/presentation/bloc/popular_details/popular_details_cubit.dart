import 'package:bloc/bloc.dart';
import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
import 'package:clean_architecture_posts_app/popular/domain/usecases/get_popular_movie_use_case.dart';
import 'package:equatable/equatable.dart';

part 'popular_details_state.dart';

class PopularDetailsCubit extends Cubit<PopularDetailsState> {
  final GetPopularMovieUseCase popularMovieUseCase;
  PopularDetailsCubit({required this.popularMovieUseCase})
      : super(PopularDetailsInitial());

  Future<void> getPopularMovie(int id) async {
    emit(LoadMovie());

    final result = await popularMovieUseCase(id);

    result.fold((failure) => emit(FailureMovie(message: failure)),
        (movie) => emit( LoadedMovie(movie: movie)));
  }
}
