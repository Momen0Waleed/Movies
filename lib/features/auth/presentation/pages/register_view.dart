import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/routes/page_routes_name.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';
import 'package:movies_app/core/widgets/icon_card_widget.dart';
import 'package:movies_app/core/widgets/language_switch.dart';
import 'package:movies_app/core/widgets/register_button_widget.dart';
import 'package:movies_app/core/widgets/text_field_widget.dart';
import 'package:movies_app/core/widgets/validators.dart';
import 'package:movies_app/features/auth/domain/entities/sign_up_request.dart';
import 'package:movies_app/features/auth/presentation/manager/auth_bloc.dart';

import '../../../../core/services/snackbar_service.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  bool isLanguageEN = true;
  final nameController = TextEditingController();
  final mailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  int selectedAvatar = 0;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text("Register")),
      body: BlocConsumer<AuthBloc, AuthStates>(
        listener: (context, state) {
          if (state is AuthLoading) {
            EasyLoading.show(status: 'Creating account...');
          } else if (state is AuthSuccess) {
            EasyLoading.dismiss();
            SnackbarService.showSuccessNotification("Account created successfully!");
            Navigator.of(context).pushReplacementNamed(PageRoutesName.login);
          } else if (state is AuthError) {
            EasyLoading.dismiss();
            SnackbarService.showErrorNotification(state.errorMessage);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CarouselSlider(
                      items: List.generate(
                        AppAssets
                            .gamer
                            .length,
                        (i) => IconCardWidget(index: i),
                      ),
                      options: CarouselOptions(
                        height: 100,
                        viewportFraction: 0.3,
                        onPageChanged: (value, _) {
                          setState(() {
                            selectedAvatar = value;
                          });
                        },
                        initialPage: 0,
                        enableInfiniteScroll: true,
                        reverse: false,
                        autoPlay: false,
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enlargeCenterPage: true,
                        enlargeFactor: 0.35,
                        scrollDirection: Axis.horizontal,
                      ),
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
                      controller: nameController,
                      validator: AppValidators.validateFullName,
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
                      controller: mailController,
                      validator: AppValidators.validateEmail,
                      errorMaxlines: 2,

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
                      errorMaxlines: 5,
                      controller: passwordController,
                      validator: AppValidators.validatePassword,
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
                      validator: (value) {
                        // This calls your central validator and passes BOTH passwords for comparison.
                        return AppValidators.validateConfirmPassword(
                          value,
                          passwordController.text,
                        );
                      },
                      errorMaxlines: 2,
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
                      validator: AppValidators.validatePhoneNumber,
                      controller: phoneController,
                      errorMaxlines: 2,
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
                          var data = SignUpRequest(
                            name: nameController.text,
                            email: mailController.text,
                            password: passwordController.text,
                            confirmPassword: confirmPasswordController.text,
                            phone: phoneController.text,
                            avaterId: selectedAvatar,
                          );
                          context.read<AuthBloc>().add(SignUpEvent(data));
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
                            Navigator.of(
                              context,
                            ).pushNamed(PageRoutesName.login);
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
                        },
                      ),
                    ),
                    SizedBox(height: 20),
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
