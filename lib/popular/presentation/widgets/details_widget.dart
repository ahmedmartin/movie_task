import 'package:cached_network_image/cached_network_image.dart';
import 'package:clean_architecture_posts_app/favorite/presentation/cubit/movie_local_storage_cubit.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DetailsWidget extends StatelessWidget{

  final Movie movie;
  final MovieLocalStorageCubit movieLocalStorageCubit;
  const DetailsWidget({super.key, required this.movie, required this.movieLocalStorageCubit});
  
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
              slivers: [
                // Large Poster
                SliverAppBar(
                  expandedHeight: 400,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    background: CachedNetworkImage(
                      imageUrl:
                          '${dotenv.env['TMDB_BIG_IMAGE_BASE_URL']}${movie.posterPath}',
                      fit: BoxFit.cover,
                    ),
                  ),
                  
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                movie.title,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            BlocBuilder<MovieLocalStorageCubit,
                        MovieLocalStorageState>(
                      bloc: movieLocalStorageCubit,
                      builder: (context, state) {
                        
                        late IconData icon ;
                        if (state is CheckMovieState) {
                          icon = state.check
                              ? Icons.favorite
                              : Icons.favorite_border;
                        } else if (state is AddMovieState) {
                          icon = Icons.favorite;
                        } else if (state is DeleteMovieState) {
                          icon = Icons.favorite_border;
                        }
                        return GestureDetector(
                          child: Icon(
                            icon,
                            color: Colors.blue[300],
                          ),
                          onTap: () {
                            if (icon == Icons.favorite) {
                              movieLocalStorageCubit
                                  .deleteMovie(movie.id);
                            } else {
                              movieLocalStorageCubit.addMovie(movie);
                            }
                          },
                        );
                      },
                    ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Year + Rating
                        Row(
                          children: [
                            Text(
                              movie.releaseDate != null
                                  ? movie.releaseDate!.split('-').first
                                  : '—',
                              style: const TextStyle(fontSize: 16),
                            ),
                            const SizedBox(width: 16),
                            const Icon(Icons.star,
                                color: Colors.amber, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              movie.voteAverage != null
                                  ? movie.voteAverage!.toStringAsFixed(1)
                                  : '—',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Overview
                        Text(
                          movie.overview?.isNotEmpty == true
                              ? movie.overview!
                              : 'No overview available for this movie.',
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
  }
}