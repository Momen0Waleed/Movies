import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/modules/home/view/widgets/gener_section_bar.dart';
import 'package:movies_app/modules/home/view/widgets/movie_card.dart';
import 'package:movies_app/modules/home/viewmodel/home_cubit.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final List<String> randomGenreList;
  @override
  void initState() {
    super.initState();
    final cubit = context.read<HomeCubit>();
    if (cubit.moviesList.isEmpty) {
      cubit.getMovieDataList(limit: 50);
    }
    randomGenreList = cubit.getRandomGenre(3);
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return BlocListener<HomeCubit, HomeState>(
      listener: (BuildContext context, HomeState state) {
        if(state is MovieLoadingState) {
          EasyLoading.show(status: "Loading movies...");
        }else if(state is MovieSuccessState ||
            state is MovieErrorState) {
          EasyLoading.dismiss();
        }
      },
  child: BlocBuilder<HomeCubit, HomeState>(
    builder: (context, state) {
      final cubit = context.read<HomeCubit>();
      // final randomGenreList=cubit.getRandomGenre(3);
      if (state is MovieLoadingState){
          EasyLoading.show(status: "Loading Movies");
        return Center();
          // Center(child: Text("Loading Movies", style: theme.textTheme.titleLarge,));
      }
      else if(state is MovieErrorState) {
        return Center(child: Text(state.message, style: theme.textTheme.titleLarge,));
      }
      else {
        if (cubit.moviesList.isEmpty) {
          return Center(child: Text("No movies available", style: theme.textTheme.titleLarge));
        }
        return SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 650,
                child: Stack(
                  children: [
                    Image.network(
                      cubit.moviesList[cubit.currentMovieIndex].coverImage,
                      width: double.infinity,
                      height: 650,
                      fit: BoxFit.cover,
                    ),
                    Image.asset(
                      AppAssets.homebackgroundImg,
                      width: double.infinity,
                      height: 650,
                      fit: BoxFit.cover,
                    ),
                    Column(
                      children: [
                        Image.asset(AppAssets.homeAvailableNowImg, width: 267),
                        CarouselSlider(
                          items: cubit.moviesList.take(5).toList().map((e) {
                            return MovieCard(
                              movieImg: e.coverImage,
                              movieRating: e.rating,
                              width: 235,
                              height: 350,
                            );
                          }).toList(),
                          options: CarouselOptions(
                            initialPage: 0,
                            height: 350,
                            viewportFraction: 0.6,
                            aspectRatio: 16 / 9,
                            enlargeCenterPage: true,
                            enlargeFactor: 0.3,
                            onPageChanged: (index, _) {
                              cubit.changeRecentMovie(index);
                            },
                          ),
                        ),
                        Image.asset(AppAssets.homeWatchNowImg, width: 354),
                      ],
                    ),
                  ],
                ),
              ),
              GenerSectionBar(genre: randomGenreList[0], moviesList: cubit.moviesList),
              GenerSectionBar(genre: randomGenreList[1], moviesList: cubit.moviesList),
              GenerSectionBar(genre: randomGenreList[2], moviesList: cubit.moviesList),
            ],
          ),
        );
      }
    },
  ),
);
  }
}
