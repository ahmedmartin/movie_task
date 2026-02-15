import 'package:bloc/bloc.dart';
import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
import 'package:clean_architecture_posts_app/popular/domain/usecases/get_popular_movies_use_case.dart';
import 'package:equatable/equatable.dart';

part 'popular_event.dart';
part 'popular_state.dart';

class PopularBloc extends Bloc<PopularEvent, PopularState> {

  final GetPopularMoviesUseCase popularMoviesUseCase;
  PopularBloc({required this.popularMoviesUseCase}) : super(PopularState.initial()) {
    on<FetchPopular>(_onFetchPopular);
    on<LoadMorePopular>(_onLoadMore);
    on<RefreshPopular>((event, emit) => add(FetchPopular()));
  }

   Future<void> _onFetchPopular(
    FetchPopular event,
    Emitter<PopularState> emit,
  ) async {
    emit(
      state.copyWith(
        pagination: state.pagination.copyWith(
          isLoading: true,
          items: [],
          page: 1,
          hasReachedMax: false,
          
        ),
      ),
    );

      final result = await popularMoviesUseCase(1);

       result.fold(
      (failure) => emit(state.copyWith(
          pagination: state.pagination.copyWith(isLoading: false, error: failure,retry: true))),
      (movies) => emit(state.copyWith(
          pagination: state.pagination.copyWith(
        isLoading: false,
        items: movies.results,
        page: 2,
        hasReachedMax: movies.page == movies.totalPages,
        error: null,
        retry: false
      ))),
    );
  }

  Future<void> _onLoadMore(
    LoadMorePopular event,
    Emitter<PopularState> emit,
  ) async {
    final pagination = state.pagination;
    if (pagination.isLoadingMore || pagination.hasReachedMax) return;

    emit(state.copyWith(
        pagination: pagination.copyWith(isLoadingMore: true, error: null,retry: false)));

    final result = await popularMoviesUseCase(pagination.page);

    result.fold(
      (failure) => emit(state.copyWith(
          pagination: pagination.copyWith(isLoadingMore: false, error: failure,retry: true))),
      (movies) => emit(state.copyWith(
          pagination: pagination.copyWith(
        isLoadingMore: false,
        items: [...pagination.items, ...movies.results],
        page: pagination.page + 1,
        hasReachedMax: movies.page == movies.totalPages,
        error: null,
        retry: false,
      ))),
    );
  }


}
