import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/di/service_locator.dart';
import 'package:movies_app/core/routes/page_routes_name.dart';
import 'package:movies_app/core/services/snackbar_service.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';
import 'package:movies_app/core/widgets/language_switch.dart';
import 'package:movies_app/core/widgets/register_button_widget.dart';
import 'package:movies_app/core/widgets/text_field_widget.dart';
import 'package:movies_app/core/widgets/validators.dart';
import 'package:movies_app/features/auth/domain/entities/sign_in_request.dart';
import 'package:movies_app/features/auth/presentation/manager/auth_bloc.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool isLanguageEN = true;
  final _formKey = GlobalKey<FormState>();
  final mailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var dynamicSize = MediaQuery.of(context).size;
    var theme = Theme.of(context).textTheme;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: BlocConsumer<AuthBloc, AuthStates>(
        listener: (context, state) {
          if (state is AuthLoading) {
            EasyLoading.show(status: 'Logging in...');
          } else if (state is AuthSuccess) {
            EasyLoading.dismiss();
            Navigator.pushNamedAndRemoveUntil(
                context, PageRoutesName.layout, (route) => false);
          } else if (state is AuthError) {
            EasyLoading.dismiss();
            print("\n the Sign In With Google Error : ${state.errorMessage}");
            SnackbarService.showErrorNotification(state.errorMessage);
          }
        },
        builder: (context, state) => Padding(
          padding: const EdgeInsets.only(
            left: 16.0,
            right: 16,
            top: 50,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  child: Image.asset(AppAssets.logoIcn,
                      width: dynamicSize.width * 0.3),
                ),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 25),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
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
                            ),
                            const SizedBox(height: 22),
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
                              validator: AppValidators.validatePassword,
                            ),
                            const SizedBox(height: 15),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.of(
                                    context,
                                  ).pushNamed(PageRoutesName.forgetPassword);
                                },
                                child: Text(
                                  "Forget Password ?",
                                  style: theme.bodySmall,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RegisterButtonWidget(
                              bgColor: ColorPallete.yellowColor,
                              child: Text(
                                "Login",
                                style: theme.titleLarge!.copyWith(
                                  color: ColorPallete.darkGreyColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              buttonAction: () {
                                if (_formKey.currentState!.validate()) {
                                  var data = SignInRequest(
                                      email: mailController.text,
                                      password: passwordController.text);
                                  context
                                      .read<AuthBloc>()
                                      .add(SignInEvent(data));
                                }
                              }),
                          const SizedBox(height: 22),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Don’t Have Account ? ",
                                style: theme.bodySmall!.copyWith(
                                    color: ColorPallete.whiteColor,
                                    fontWeight: FontWeight.w900),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(
                                    context,
                                  ).pushNamed(PageRoutesName.register);
                                },
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2),
                                ),
                                child: Text(
                                  "Create One",
                                  style: theme.bodySmall!.copyWith(
                                      color: ColorPallete.yellowColor,
                                      fontWeight: FontWeight.w900),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 22),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  height: 3,
                                  color: ColorPallete.yellowColor,
                                  indent: 10,
                                  endIndent: 10,
                                ),
                              ),
                              Text(" OR ",
                                  style: theme.bodyLarge!.copyWith(
                                    color: ColorPallete.yellowColor,
                                  )),
                              Expanded(
                                child: Divider(
                                  height: 3,
                                  color: ColorPallete.yellowColor,
                                  indent: 10,
                                  endIndent: 10,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 22),
                          RegisterButtonWidget(
                            bgColor: ColorPallete.yellowColor,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(AppAssets.googleIcon,
                                    height: 30),
                                const SizedBox(width: 10),
                                Text(
                                  "Login with Google",
                                  style: theme.titleLarge!.copyWith(
                                    color: ColorPallete.darkGreyColor,
                                  ),
                                ),
                              ],
                            ),
                            buttonAction: () async {
                              context.read<AuthBloc>().add(SignInWithGoogleEvent());
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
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
                const SizedBox(
                  height: 20,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}