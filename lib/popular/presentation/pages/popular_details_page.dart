import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:clean_architecture_posts_app/core/widgets/failure_widget.dart';
import 'package:clean_architecture_posts_app/favorite/presentation/cubit/movie_local_storage_cubit.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
import 'package:clean_architecture_posts_app/popular/presentation/bloc/popular_details/popular_details_cubit.dart';
import 'package:clean_architecture_posts_app/popular/presentation/widgets/details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class PopularDetailsPage extends StatefulWidget {
  final int id;
  final Movie? movie;
  const PopularDetailsPage({required this.id, super.key, this.movie});

  @override
  State<PopularDetailsPage> createState() => _PopularDetailsPageState();
}

class _PopularDetailsPageState extends State<PopularDetailsPage> {
  late final MovieLocalStorageCubit movieLocalStorageCubit;
  late final PopularDetailsCubit popularDetailsCubit;

  @override
  void initState() {
    final GetIt getIt = GetIt.instance;
    movieLocalStorageCubit = getIt<MovieLocalStorageCubit>();
    movieLocalStorageCubit.checkMovie(widget.id);
    if (widget.movie == null) {
      popularDetailsCubit = getIt<PopularDetailsCubit>();
      popularDetailsCubit.getPopularMovie(widget.id);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.movie == null
          ? BlocBuilder<PopularDetailsCubit, PopularDetailsState>(
              bloc: popularDetailsCubit,
              builder: (context, state) {
                if (state is LoadMovie) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is FailureMovie) {
                  
            if(state.message is ServerFailure){
              return FailureWidget(message: 'Server Error ..!',onTap: () {
                popularDetailsCubit.getPopularMovie(widget.id);
              },);
            }else if(state.message is OfflineFailure){
              return FailureWidget(message: 'Recconct your network and try ..!',onTap: () {
                popularDetailsCubit.getPopularMovie(widget.id);
              },);
            
          }else{
            return FailureWidget(message: state.message.toString(),onTap: () {
                popularDetailsCubit.getPopularMovie(widget.id);
              },);
          }
                } else if (state is LoadedMovie) {
                  final movie = state.movie;
                  return DetailsWidget(
                      movie: movie,
                      movieLocalStorageCubit: movieLocalStorageCubit);
                } else {
                  return const SizedBox();
                }
              },
            )
          : DetailsWidget(
              movie: widget.movie!,
              movieLocalStorageCubit: movieLocalStorageCubit),
    );
  }
}
