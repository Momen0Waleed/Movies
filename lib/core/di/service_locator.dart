import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:movies_app/features/auth/data/data_sources/auth_data_source.dart';
import 'package:movies_app/features/auth/data/repositories_imp/auth_repo_imp.dart';
import 'package:movies_app/features/auth/domain/repositories/auth_repo.dart';
import 'package:movies_app/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:movies_app/features/auth/domain/use_cases/sign_in_with_google_use_case.dart';
import 'package:movies_app/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:movies_app/features/auth/presentation/manager/auth_bloc.dart';

// Create a global instance of GetIt
final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<Dio>(() => Dio(
    BaseOptions(
      baseUrl: 'https://route-movie-apis.vercel.app',
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  ));

  // Data Sources
  getIt.registerLazySingleton<AuthInterfaceDataSource>(
          () => RemoteAuthDataSource(getIt<Dio>()));

  // Repositories
  getIt.registerLazySingleton<AuthRepo>(
          () => AuthRepoImp(getIt<AuthInterfaceDataSource>()));

  // Use Cases
  getIt.registerLazySingleton<SignInUseCase>(
          () => SignInUseCase(getIt<AuthRepo>()));
  getIt.registerLazySingleton<SignUpUseCase>(
          () => SignUpUseCase(getIt<AuthRepo>()));

  getIt.registerLazySingleton<SignInWithGoogleUseCase>(
          () => SignInWithGoogleUseCase(getIt<AuthRepo>()));

  // BLoCs
  // Register AuthBloc as a factory, so a new instance is created every time it's requested.
  getIt.registerFactory<AuthBloc>(() => AuthBloc(
    signInUseCase: getIt<SignInUseCase>(),
    signUpUseCase: getIt<SignUpUseCase>(),
    signInWithGoogleUseCase: getIt<SignInWithGoogleUseCase>(),
  ));
}