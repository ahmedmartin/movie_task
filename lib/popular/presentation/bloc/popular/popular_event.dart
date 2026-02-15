part of 'popular_bloc.dart';

class PopularEvent extends Equatable {
  const PopularEvent();

  @override
  List<Object> get props => [];
}




class FetchPopular extends PopularEvent {}

class LoadMorePopular extends PopularEvent {}

class RefreshPopular extends PopularEvent {}