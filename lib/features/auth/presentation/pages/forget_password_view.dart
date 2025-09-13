import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';
import 'package:movies_app/core/widgets/register_button_widget.dart';

import '../../../../core/widgets/text_field_widget.dart';



class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {

  final mailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        forceMaterialTransparency: true,
        backgroundColor:ColorPallete.backgroundBlackColor,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: ColorPallete.yellowColor, size: 30),
        ),
        title: Text(
          "Forget Password",
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height * 0.6,
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          spacing: 25,
          children: [
            Expanded(
              child: Image.asset(AppAssets.forgetPasswordImage, fit: BoxFit.cover),
            ),
            TextFieldWidget(
              color: ColorPallete.darkGreyColor,
              textColor: ColorPallete.whiteColor,
              title: "Email",
              prefixIcon: Icon(
                Icons.mail_rounded,
                color:ColorPallete.whiteColor,
              ),
              controller: mailController,
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return "Email is required";
                }
                return null;
              },
            ),
            RegisterButtonWidget(
              bgColor: ColorPallete.yellowColor,
              child: Text(
                "Verify Email",
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(color: ColorPallete.darkGreyColor),
                textAlign: TextAlign.center,
              ),
              buttonAction: () {
                /// TODO: Handle the reset password
              },
            ),
          ],
        ),

      ),
    );
  }
}
