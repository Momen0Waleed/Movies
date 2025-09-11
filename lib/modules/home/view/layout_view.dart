import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';
import 'package:movies_app/modules/home/viewmodel/home_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LayoutView extends StatelessWidget {
  const LayoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: BlocBuilder< HomeCubit,HomeState>(
        builder: (context, state) {
          final cubit=context.read<HomeCubit>();
          return Scaffold(
            extendBody: true,
            body: cubit.screens[cubit.currentScreenIndex],
            bottomNavigationBar: Container(
              margin: EdgeInsets.all(8),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(16),
                child: BottomNavigationBar(
                  showSelectedLabels: false,
                  showUnselectedLabels: false,
                  currentIndex: cubit.currentScreenIndex,
                  onTap: (index){
                    cubit.changeScreen(index);
                  },
                  items: [
                    BottomNavigationBarItem(
                        icon: ImageIcon(
                          AssetImage(AppAssets.homeIcn),
                          color: ColorPallete.whiteColor,
                        ),
                        activeIcon: ImageIcon(
                          AssetImage(AppAssets.homeIcn),
                          color: ColorPallete.yellowColor,
                        ),
                        label: "Home"
                    ),
                    BottomNavigationBarItem(
                        icon: ImageIcon(
                          AssetImage(AppAssets.searchIcn),
                          color: ColorPallete.whiteColor,
                        ),
                        activeIcon: ImageIcon(
                          AssetImage(AppAssets.searchIcn),
                          color: ColorPallete.yellowColor,
                        ),
                        label: "Home"
                    ),
                    BottomNavigationBarItem(
                        icon: ImageIcon(
                          AssetImage(AppAssets.browseIcn),
                          color: ColorPallete.whiteColor,
                        ),
                        activeIcon: ImageIcon(
                          AssetImage(AppAssets.browseIcn),
                          color: ColorPallete.yellowColor,
                        ),
                        label: "Browse"
                    ),
                    BottomNavigationBarItem(
                        icon: ImageIcon(
                          AssetImage(AppAssets.profileIcn),
                          color: ColorPallete.whiteColor,
                        ),
                        activeIcon: ImageIcon(
                          AssetImage(AppAssets.profileIcn),
                          color: ColorPallete.yellowColor,
                        ),
                        label: "Profile"
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
