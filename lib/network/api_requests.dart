import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:movies_app/network/api_constants.dart';
import 'package:movies_app/network/end_points.dart';

import '../modules/home/model/movie_data_model.dart';

abstract class ApiRequests{

  static Future<List<MovieShallowDataModel>> getMoviesList({required int limit, String? genre}) async{
    Map<String, dynamic> queryParameters = {
      "limit": limit.toString(),
    };
    if (genre != null) queryParameters["genre"] = genre;
    final response= await http.get(
      Uri.https(ApiConstants.baseUrl,EndPoints.listMovies,queryParameters),
    );
    var data= jsonDecode(response.body);
    try{
      if(response.statusCode==200 && data['status']=="ok"){
        final movieJson= data["data"]["movies"] as List<dynamic>;
        final movieList=movieJson.map((e)=>MovieShallowDataModel.fromMap(e)).toList();
        return movieList;
      }else{
        return [
        //   MovieShallowDataModel(
        //   id: 1,
        //   title: "Test Movie",
        //   rating: "1",
        //   genres: ["Action", "Drama"],
        //   coverImage: "https://yts.mx/assets/images/movies/the_dark_knight_2008/large-cover.jpg",
        // ),
        ];
      }
    }catch (e){
      throw Exception(e);
    }
  }
}