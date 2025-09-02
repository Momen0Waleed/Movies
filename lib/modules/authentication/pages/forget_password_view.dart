import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/modules/authentication/pages/widgets/register_button_widget.dart';
import 'package:movies_app/modules/authentication/pages/widgets/text_field_widget.dart';

import '../../../core/routes/page_routes_name.dart';
import '../../../core/theme_manager/color_pallete.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text("Forget Password")),
      body: Column(
        children: [
          Image(
            image: AssetImage(AppAssets.forgetPass),
            width: 430,
            height: 430,
          ),
          SizedBox(height: 24),
          TextFieldWidget(
            color: ColorPallete.darkGreyColor,
            textColor: ColorPallete.whiteColor,
            title: "Email",
            prefixIcon: Icon(
              Icons.mail_rounded,
              color: ColorPallete.whiteColor,
            ),
            validator: (String? value) {
              if (value == null || value.isEmpty) {
                return "Email is required";
              }
              if (!value.contains('@')) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          SizedBox(height: 24),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
            child: RegisterButtonWidget(
              bgColor: ColorPallete.yellowColor,
              child: Text(
                "Verify Email",
                style: theme.titleLarge!.copyWith(
                  color: ColorPallete.darkGreyColor,
                ),
                textAlign: TextAlign.center,
              ),
              buttonAction: () {
                if (_formKey.currentState!.validate()) {
                  EasyLoading.show();
                  Navigator.of(
                    context,
                  ).pushReplacementNamed(PageRoutesName.layout);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
