import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:movies_app/modules/home/view/sub_modules/browse_view.dart';
import 'package:movies_app/modules/home/view/sub_modules/home_view.dart';
import 'package:movies_app/modules/home/view/sub_modules/profile_view.dart';
import 'package:movies_app/modules/home/view/sub_modules/search_view.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  //////////////////////////////
  int currentScreenIndex=0;
  final List<Widget> screens=[
    HomeView(),
    SearchView(),
    BrowseView(),
    ProfileView(),
  ];
  void changeScreen(int index){
    currentScreenIndex=index;
    emit(ChangeScreenState(index));
  }
  //////////////////////////////
  int currentMovieIndex=0;
  void changeRecentMovie(int index){
    currentMovieIndex=index;
    emit(ChangeScreenState(index));
  }
  //////////////////////////////

}
