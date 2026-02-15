import 'package:flutter_dotenv/flutter_dotenv.dart';

// const BaseURL = "https://api.themoviedb.org/3/movie/";


// const CompoundsURL = '$BaseURL/compounds.json';
// const AreasURL = '$BaseURL/areas.json';
// const FiltersURL = '$BaseURL/properties-get-filter-options.json';
// const SearchURL = '$BaseURL/properties-search.json';



final PopularMoviesURL = '${dotenv.env['TMDB_BASE_URL']}/movie/popular';
String PopularMovieURL(int id) => '${dotenv.env['TMDB_BASE_URL']}/movie/$id';
