// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_assets.dart';

import '../theme_manager/color_pallete.dart';

class IconCardWidget extends StatelessWidget {
  const IconCardWidget({super.key, required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: ColorPallete.darkGreyColor.withOpacity(0.1),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          AppAssets.gamer[index],
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
