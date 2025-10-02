import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:movies_app/core/di/service_locator.dart';
import 'package:movies_app/core/routes/app_routes.dart';
import 'package:movies_app/core/routes/page_routes_name.dart';
import 'package:movies_app/core/services/local_storage_services.dart';
import 'package:movies_app/core/theme_manager/theme_manager.dart';
import 'package:movies_app/features/auth/presentation/manager/auth_bloc.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageServices.init();
  setupServiceLocator();
  runApp(
    BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: PageRoutesName.initial,
      builder: EasyLoading.init(builder: BotToastInit()),
      onGenerateRoute: AppRoutes.onGenerateRoutes,
      theme: ThemeManager.mainDarkTheme,
    );
  }
}