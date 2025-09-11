import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/modules/home/view/widgets/movie_card.dart';
import 'package:movies_app/modules/home/viewmodel/home_cubit.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              final cubit= context.read<HomeCubit>();
              return SizedBox(
                height: 650,
                child: Stack(
                  children: [
                    Image.asset(
                      AppAssets.onBoardingImgsList[cubit.currentMovieIndex],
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
                          items: AppAssets.onBoardingImgsList.map((e) {
                            return MovieCard(movieImg: e, movieRating: 8.1, width: 235, height: 350);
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
              );
            },
          ),
        ],
      ),
    );
  }
}
