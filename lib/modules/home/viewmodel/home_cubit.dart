import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:movies_app/modules/home/model/movie_data_model.dart';
import 'package:movies_app/modules/home/view/sub_modules/browse_view.dart';
import 'package:movies_app/modules/home/view/sub_modules/home_view.dart';
import 'package:movies_app/modules/home/view/sub_modules/profile_view.dart';
import 'package:movies_app/modules/home/view/sub_modules/search_view.dart';
import 'package:movies_app/network/api_requests.dart';
import 'dart:math';


part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  //////////////////////////////
  int currentScreenIndex = 0;
  final List<Widget> screens = [
    HomeView(),
    SearchView(),
    BrowseView(),
    ProfileView(),
  ];

  void changeScreen(int index) {
    currentScreenIndex = index;
    emit(ChangeScreenState(index));
  }

  //////////////////////////////
  int currentMovieIndex = 0;

  void changeRecentMovie(int index) {
    currentMovieIndex = index;
    emit(RecentMovieState(index));
  }

  //////////////////////////////
  List<MovieShallowDataModel> moviesList = [];

  Future<void> getMovieDataList({required int limit, String? genre}) async {
    try {
      emit(MovieLoadingState());
      moviesList = await ApiRequests.getMoviesList(limit: limit, genre: genre);
      emit(MovieSuccessState(moviesList));
    } catch (e, stack) {
      print("❌ Cubit caught error: $e");
      print(stack);
      emit(MovieErrorState(e.toString()));
    }
  }
  ///////////////////////////////
  List<String> moviesGenreList = [
    "Action",
    "Adventure",
    "Animation",
    "Comedy",
    "Drama",
    "Romance",
    "Horror",
    "Fantasy",
    "Sci-Fi",
    "Documentary",
    "History",
    "Music",
  ];
  List<String> getRandomGenre(int count){
    List<String> tempList=List<String>.from(moviesGenreList);
    tempList.shuffle(Random());
    return tempList.take(count).toList();
  }

}
