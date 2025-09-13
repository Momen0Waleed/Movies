import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/routes/page_routes_name.dart';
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
      body: BlocProvider(
        create: (context) => AuthBloc(),
        child: BlocConsumer(
            listener: (context,state){
              if (state is AuthError) {
                state.errorMessage;
                // show snackbar
              }
              if (state is AuthSuccess) {
                Navigator.pushNamedAndRemoveUntil(
                    context, PageRoutesName.layout, (route) => false);
              }
            },
          builder: (context,state) => Padding(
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
                    child: Image.asset(AppAssets.logoIcn, width: dynamicSize.width * 0.3),
                  ),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.symmetric(vertical: 25),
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
                                  color:ColorPallete.whiteColor,
                                ),
                                controller: mailController,
                                validator: AppValidators.validateEmail,
                              ),
                              SizedBox(height: 22,),
                              TextFieldWidget(
                                isPassword: true,
                                color: ColorPallete.darkGreyColor,
                                textColor: ColorPallete.whiteColor,
                                title: "Password",
                                prefixIcon: Icon(
                                  Icons.lock_rounded,
                                  color:ColorPallete.whiteColor,
                                ),
                                controller: passwordController,
                                validator:AppValidators.validatePassword,
                              ),
                              SizedBox(height: 15,),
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
                          spacing: 22,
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
                                    EasyLoading.show();
                                    /// TODO: make this push replacement
                                    var data = SignInRequest(
                                        name: "hossam.bakry200@gmail.com",
                                        password: "Asdf@1234");
                                    context.read<AuthBloc>().add(SignInEvent(data));
                                    // Navigator.of(context).pushNamed(PageRoutesName.layout);
                                  }
                                }
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Don’t Have Account ? ",
                                  style: theme.bodySmall!.copyWith(
                                      color:ColorPallete.whiteColor,
                                      fontWeight: FontWeight.w900
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(
                                      context,
                                    ).pushNamed(PageRoutesName.register);
                                  },
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.symmetric(horizontal: 2),
                                  ),
                                  child: Text(
                                    "Create One",
                                    style: theme.bodySmall!.copyWith(
                                        color:ColorPallete.yellowColor,
                                        fontWeight: FontWeight.w900
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
                                Text(" OR ", style: theme.bodyLarge!.copyWith(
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

                            /// Google Login Button
                            RegisterButtonWidget(
                              bgColor:ColorPallete.yellowColor,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(AppAssets.googleIcon, height: 30),
                                  SizedBox(width: 10),
                                  Text(
                                    "Login with Google",
                                    style: theme.titleLarge!.copyWith(
                                      color: ColorPallete.darkGreyColor,
                                    ),
                                  ),
                                ],
                              ),
                              buttonAction: () async {
                                // final success = await FirebaseAuthenticationUtils.signInWithGoogle();
                                // if (success) {
                                //   final uid = FirebaseAuth.instance.currentUser!.uid;
                                //   final userDoc = await FirebaseFirestore.instance.collection("users").doc(uid).get();
                                //
                                //   if (!userDoc.exists) {
                                //     await FirebaseFirestore.instance.collection("users").doc(uid).set({
                                //       "email": FirebaseAuth.instance.currentUser!.email,
                                //       "createdAt": FieldValue.serverTimestamp(),
                                //     });
                                //   }

                                /// TODO: make this push replacement
                                Navigator.of(context).pushNamed(PageRoutesName.updateProfile);
                                // }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 25),
                    child: LanguageSwitch(
                      onLanguageChanged: (bool value) async {
                        setState(() {
                          isLanguageEN = value;
                        });
                        // isLanguageEN = !isLanguageEN;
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
                  SizedBox(height: 20,)
                ],
              ),
            ),
          ),
        ),

      ),
    );
  }
}
