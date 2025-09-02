import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/modules/authentication/pages/widgets/register_button_widget.dart';
import 'package:movies_app/modules/authentication/pages/widgets/text_field_widget.dart';

import '../../../core/routes/page_routes_name.dart';
import '../../../core/theme_manager/color_pallete.dart';
import '../../../core/widgets/language_switch.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  bool isLanguageEN = true;
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text("Register")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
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
                          'assets/animations/gamer1.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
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
                          'assets/animations/gamer2.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      width: 80,
                      height: 80,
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
                          'assets/animations/gamer3.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                TextFieldWidget(
                  color: ColorPallete.darkGreyColor,
                  textColor: ColorPallete.whiteColor,
                  title: "Name",
                  prefixIcon: ImageIcon(
                    AssetImage(AppAssets.identificationICn),
                    color: ColorPallete.whiteColor,
                  ),
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Name is required";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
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
                const SizedBox(height: 24),
                TextFieldWidget(
                  isPassword: true,
                  color: ColorPallete.darkGreyColor,
                  textColor: ColorPallete.whiteColor,
                  title: "Password",
                  prefixIcon: Icon(
                    Icons.lock_rounded,
                    color: ColorPallete.whiteColor,
                  ),
                  controller: passwordController,
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Password is required";
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                TextFieldWidget(
                  isPassword: true,
                  color: ColorPallete.darkGreyColor,
                  textColor: ColorPallete.whiteColor,
                  title: "Confirm Password",
                  prefixIcon: Icon(
                    Icons.lock_rounded,
                    color: ColorPallete.whiteColor,
                  ),
                  controller: confirmPasswordController,
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Please confirm your password";
                    }
                    if (value != passwordController.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                TextFieldWidget(
                  color: ColorPallete.darkGreyColor,
                  textColor: ColorPallete.whiteColor,
                  title: "Phone Number",
                  prefixIcon: Icon(
                    Icons.phone,
                    color: ColorPallete.whiteColor,
                  ),
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Phone is required";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                RegisterButtonWidget(
                  bgColor: ColorPallete.yellowColor,
                  child: Text(
                    "Create Account",
                    style: theme.titleLarge!.copyWith(
                      color: ColorPallete.darkGreyColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  buttonAction: () {
                    if (_formKey.currentState!.validate()) {
                      EasyLoading.show();
                      Navigator.of(context).pushReplacementNamed(PageRoutesName.layout);
                    }
                  },
                ),
                const SizedBox(height: 17),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Already Have Account ?",
                      style: theme.bodySmall!.copyWith(
                        color: ColorPallete.whiteColor,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(PageRoutesName.login);
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                      ),
                      child: Text(
                        "Login",
                        style: theme.bodySmall!.copyWith(
                          color: ColorPallete.yellowColor,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 17),
                Container(
                  margin: const EdgeInsets.only(top: 25),
                  child: LanguageSwitch(
                    onLanguageChanged: (bool value) async {
                      setState(() {
                        isLanguageEN = value;
                      });
                      // provider.changeLanguage(isLanguageEN ? "en" : "ar");
                      // WidgetsBinding.instance.addPostFrameCallback((_) {
                      //   _formKey.currentState?.validate();
                      // });
                      // await LocalStorageServices.setString(
                      //   LocalStorageKeys.languageKey,
                      //   value ? "en" : "ar",
                      // );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}