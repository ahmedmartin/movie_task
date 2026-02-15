part of 'popular_details_cubit.dart';

class PopularDetailsState extends Equatable {
  const PopularDetailsState();

  @override
  List<Object> get props => [];
}

class PopularDetailsInitial extends PopularDetailsState {}

class LoadMovie extends PopularDetailsState {}

class LoadedMovie extends PopularDetailsState {
  final Movie movie;

  const LoadedMovie({required this.movie});
}

class FailureMovie extends PopularDetailsState {
  final Failure message;

  const FailureMovie({required this.message});
}
