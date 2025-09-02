import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';


class LanguageSwitch extends StatefulWidget {
  final ValueChanged<bool> onLanguageChanged;
  const LanguageSwitch({super.key, required this.onLanguageChanged});

  @override
  State<LanguageSwitch> createState() => _LanguageSwitchState();
}

class _LanguageSwitchState extends State<LanguageSwitch> {

  @override
  Widget build(BuildContext context) {
  bool isLanguageEN = true;
    return GestureDetector(
      onTap: () {
        setState(() {
          // isLanguageEN = provider.isEnglish();
          isLanguageEN = !isLanguageEN;
          // widget.onLanguageChanged(isLanguageEN);
          // widget.onLanguageChanged(!isLanguageEN);
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 800),
        curve: Curves.easeInOut,
        width: 100,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(width: 3, color: ColorPallete.yellowColor),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 500),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: isLanguageEN
                    ? ColorPallete.yellowColor
                    : Colors.transparent,
              ),
              padding: EdgeInsets.only(top: 3, bottom: 3, right: 3),
              child: CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage(AppAssets.flagUS),
              ),
            ),
            AnimatedContainer(
              duration: Duration(milliseconds: 500),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: isLanguageEN
                    ? Colors.transparent
                    : ColorPallete.yellowColor,
              ),
              padding: EdgeInsets.only(top: 3, bottom: 3, left: 3),
              child: CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage(AppAssets.flagEG),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
