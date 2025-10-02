import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';
import 'package:movies_app/modules/home/model/movie_data_model.dart';
import 'package:movies_app/modules/home/view/widgets/movie_card.dart';

class GenerSectionBar extends StatelessWidget {
  const GenerSectionBar({
    super.key,
    required this.genre,
    required this.moviesList,
  });

  final String genre;
  final List<MovieShallowDataModel> moviesList;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    List<MovieShallowDataModel> genreMoviesList = moviesList
        .where((e) => e.genres.contains(genre))
        .toList();

    if (genreMoviesList.isEmpty) {
      return const SizedBox.shrink();
    }
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 10),
      height: 290,
      child: Column(
        children: [
          Row(
            children: [
              Text(genre, style: theme.textTheme.titleLarge),
              Spacer(),
              Bounceable(
                onTap: () {},
                child: Row(
                  spacing: 5,
                  children: [
                    Text(
                      "See More",
                      style: theme.textTheme.titleLarge!.copyWith(
                        color: ColorPallete.yellowColor,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_sharp,
                      size: 20,
                      color: ColorPallete.yellowColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return MovieCard(
                  movieImg: genreMoviesList[index].coverImage,
                  movieRating: genreMoviesList[index].rating,
                  width: 140,
                  height: 220,
                );
              },
              separatorBuilder: (_, _) {
                return SizedBox(width: 16);
              },
              itemCount: genreMoviesList.length > 5
                  ? 5
                  : genreMoviesList.length,
            ),
          ),
        ],
      ),
    );
  }
}
