import 'package:clean_architecture_posts_app/popular/data/models/movie_model.dart';
import 'package:clean_architecture_posts_app/popular/domain/entities/movie_list.dart';

class MoviesListModel extends MoviesList{

  MoviesListModel({page, results, totalPages, totalResults}) : super(page: page, results: results, totalPages: totalPages, totalResults: totalResults,);

  factory MoviesListModel.fromJson(Map<String, dynamic> json) {
    return MoviesListModel(
            page: json["page"],
            results: List<MovieModel>.from(json["results"]!.map((x) => MovieModel.fromJson(x))),
            totalPages: json["total_pages"],
            totalResults: json["total_results"],
        );
  }

}

