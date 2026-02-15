
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';

abstract class FavoriteRepo{
    createMovie(Movie movie);

    Movie getMovie(int movieId);
    List<Movie> getAllMovie();

    deleteMovie(int movieId);

    bool checkMovieAvailable(int movieId);
}