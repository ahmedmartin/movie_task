import 'package:clean_architecture_posts_app/popular/data/models/movie_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class FavoriteLocaleDataSource{
    createmovie(MovieModel movie);

   MovieModel getMovie(int movieId);
   List<MovieModel> getAllMovies();

    deleteMovie(int movieId);

    bool checkMovieAvailable(int movieId);
}

class FavoriteLocaleDataSourceImp extends FavoriteLocaleDataSource {

  final Box movieBox;

  FavoriteLocaleDataSourceImp({required this.movieBox});
    // Box which will use to store the things
    
    
    // Create or add single data in hive
    @override
      createmovie(MovieModel movie) async {
        
       await movieBox.put(movie.id, movie.toJson());
        
    }
    
    // Create or add multiple data in hive
    // addAllApartment(List data) {
    //     apartmentBox.addAll(data);
    // }
    
    // Get All data  stored in hive
    @override
    List<MovieModel> getAllMovies() {
        final data =
        movieBox.keys.map((key) {
            
            return getMovie(key);
        }).toList();
        
        return data.reversed.toList();
    }
    
    // Get data for particular apartment in hive
    @override
      MovieModel getMovie(int key)  {
        final data =  movieBox.get(key);
        final object = castToStringDynamicMap(data);
       return MovieModel.fromJson(object);
    }
    
    Map<String, dynamic> castToStringDynamicMap(Map map) {
  return map.map((key, value){
    if(value is Map){
     value = castToStringDynamicMap(value);
    }
    return MapEntry(key.toString(), value);});
}
    // update data for particular apartment in hive
    // static updateApartment(int key, Map data) {
    //     apartmentBox.put(key, data);
    // }
    
    // delete data for particular apartment in hive
    @override
     deleteMovie(int key) {
        movieBox.delete(key);
    }
    
      @override
      bool checkMovieAvailable(int movieId) {
        return movieBox.containsKey(movieId);
      }
    
    // delete data for particular apartment in hive
    // static deleteAllApartment(int key) {
    //     return apartmentBox.deleteAll(apartmentBox.keys);
    // }
}