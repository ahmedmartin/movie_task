import 'package:clean_architecture_posts_app/favorite/presentation/cubit/movie_local_storage_cubit.dart';
import 'package:clean_architecture_posts_app/popular/presentation/pages/popular_details_page.dart';
import 'package:clean_architecture_posts_app/popular/presentation/widgets/item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  late final MovieLocalStorageCubit cubit;

  @override
  void initState() {
    final GetIt getIt = GetIt.instance;
    cubit = getIt<MovieLocalStorageCubit>();
    cubit.getAllMovies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite'),
        centerTitle: false,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[300],
      body: BlocBuilder<MovieLocalStorageCubit, MovieLocalStorageState>(
        bloc: cubit,
        builder: (context, state) {
          if (state is GetAllMovieState) {
            if (state.movies.isEmpty) {
              return const Center(
                child: Icon(
                  Icons.favorite,
                  size: 150,
                  color: Colors.blue,
                ),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: ListView.separated(
                  itemCount: state.movies.length,
                  itemBuilder: (context, index) => GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PopularDetailsPage(
                                id: state.movies[index].id,
                                movie: state.movies[index],
                              ),
                            )).then((_) {
                          cubit.getAllMovies(); // 🔥 refresh when coming back
                        });
                      },
                      child: ItemWidget(movie: state.movies[index])),
                  separatorBuilder: (context, index) => const SizedBox(
                    height: 10,
                  ),
                ),
              );
            }
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
