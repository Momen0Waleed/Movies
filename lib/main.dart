import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:movies_app/core/di/service_locator.dart';
import 'package:movies_app/core/routes/app_routes.dart';
import 'package:movies_app/core/routes/page_routes_name.dart';
import 'package:movies_app/core/services/local_storage_services.dart';
import 'package:movies_app/core/theme_manager/theme_manager.dart';

import 'features/auth/presentation/manager/auth_bloc.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageServices.init();
  setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: PageRoutesName.initial,
        onGenerateRoute: AppRoutes.onGenerateRoutes,
        theme: ThemeManager.mainDarkTheme,
        builder: EasyLoading.init(builder: BotToastInit()),
      ),
    );
  }
}
