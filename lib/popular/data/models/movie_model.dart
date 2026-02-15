
import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';

class MovieModel extends Movie{


  MovieModel(
      {adult,
      backdropPath,
      id,
      originalLanguage,
      originalTitle,
      overview,
      popularity,
      posterPath,
      releaseDate,
      title,
      video,
      voteAverage,
      voteCount}) : super(adult, backdropPath,  id, originalLanguage, originalTitle, overview, popularity, posterPath, releaseDate, title, video, voteAverage, voteCount);

  factory MovieModel.fromJson(Map<String, dynamic> json) {

    return MovieModel(
    adult : json['adult'],
    backdropPath : json['backdrop_path'],
    id : json['id'],
    originalLanguage : json['original_language'],
    originalTitle : json['original_title'],
    overview : json['overview'],
    popularity : json['popularity'],
    posterPath : json['poster_path'],
    releaseDate : json['release_date'],
    title : json['title'],
    video : json['video'],
    voteAverage : json['vote_average'],
    voteCount : json['vote_count'],
    );
  }

  
}