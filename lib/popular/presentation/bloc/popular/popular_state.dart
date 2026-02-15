part of 'popular_bloc.dart';

class PopularState {
  final PaginationState pagination;

  const PopularState({required this.pagination});

  factory PopularState.initial() {
    return PopularState(
      pagination: PaginationState.initial(),
    );
  }

  PopularState copyWith({
    PaginationState? pagination,
  }) {
    return PopularState(
      pagination: pagination ?? this.pagination,
    );
  }
}




class PaginationState {
  final List<Movie> items;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final int page;
  final Failure? error;
  final bool retry;

  const PaginationState( {
    required this.items,
    required this.isLoading,
    required this.isLoadingMore,
    required this.hasReachedMax,
    required this.page, 
    this.error,
    required this.retry,
  });

  factory PaginationState.initial() {
    return const PaginationState(
      items: [],
      isLoading: false,
      isLoadingMore: false,
      hasReachedMax: false,
      page: 1,
      error: null,
      retry: false,
    );
  }

  PaginationState copyWith({
    List<Movie>? items,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasReachedMax,
    int? page,
    Failure? error,
    bool? retry,
  }) {
    return PaginationState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      page: page ?? this.page,
      error: error,
      retry: retry??this.retry,
    );
  }
}
