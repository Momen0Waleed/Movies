import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({
    super.key,
    required this.movieImg,
    required this.movieRating,
    required this.width,
    required this.height,
  });

  final String movieImg;
  final String movieRating;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          // child: Image.network(
          //   movieImg,
          //   fit: BoxFit.cover,
          //   width: width,
          //   height: height,
          // ),
          child: CachedNetworkImage(
            imageUrl: movieImg,
            imageBuilder: (context, imageProvider) => Container(
              height: height,
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
              ),
            ),
            placeholder: (context, url) => SizedBox(
              height: height,
              width: width,
              child: Center(
                child: CircularProgressIndicator(
                  color: ColorPallete.yellowColor,
                ),
              ),
            ),
            errorWidget: (context, url, error) =>
                Icon(Icons.error, color: ColorPallete.whiteColor, size: 40),
          ),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 9, vertical: 11),
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: Color(0x371312B5),
              borderRadius: BorderRadiusGeometry.circular(16),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(movieRating, style: theme.textTheme.titleLarge),
                SizedBox(width: 8),
                ImageIcon(
                  AssetImage(AppAssets.starIcn),
                  size: 20,
                  color: ColorPallete.yellowColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
