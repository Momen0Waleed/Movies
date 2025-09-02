import 'package:flutter/material.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';

class LayoutView extends StatelessWidget {
  const LayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Layout",style: TextStyle(color: ColorPallete.whiteColor),),),

    );
  }
}
