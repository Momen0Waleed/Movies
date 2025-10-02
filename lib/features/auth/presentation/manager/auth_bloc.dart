  import 'dart:async';
  import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
  import 'package:movies_app/core/failures/server_failure.dart';
  import 'package:movies_app/features/auth/domain/entities/sign_in_request.dart';
  import 'package:movies_app/features/auth/domain/entities/sign_up_request.dart';
  import 'package:movies_app/features/auth/domain/use_cases/sign_in_use_case.dart';
  import 'package:movies_app/features/auth/domain/use_cases/sign_in_with_google_use_case.dart';
  import 'package:movies_app/features/auth/domain/use_cases/sign_up_use_case.dart'; // Assuming you have this use case

  part 'auth_events.dart';
  part 'auth_states.dart';

  class AuthBloc extends Bloc<AuthEvents, AuthStates> {
    final SignInUseCase signInUseCase;
    final SignUpUseCase signUpUseCase;
    final SignInWithGoogleUseCase signInWithGoogleUseCase;

    AuthBloc({
      required this.signInUseCase,
      required this.signUpUseCase,
      required this.signInWithGoogleUseCase,
    }) : super(AuthInitial()) {
      on<SignInEvent>(_signIn);
      on<SignUpEvent>(_signUp);
      on<SignInWithGoogleEvent>(_signInWithGoogle);
    }

    FutureOr<void> _signIn(SignInEvent event, Emitter<AuthStates> emit) async {
      emit(AuthLoading());
      final result = await signInUseCase(event.data);

      return result.fold(
        (fail) {
          var serverError = fail as ServerFailure;
          emit(
            AuthError(
              errorMessage: serverError.message ?? "Something went wrong",
            ),
          );
        },
        (data) {
          emit(AuthSuccess());
        },
      );
    }

    // New method to handle the sign-up logic
    FutureOr<void> _signUp(SignUpEvent event, Emitter<AuthStates> emit) async {
      emit(AuthLoading());
      final result = await signUpUseCase(event.data);

      return result.fold(
        (fail) {
          var serverError = fail as ServerFailure;
          emit(
            AuthError(
              errorMessage: serverError.message ?? "Something went wrong",
            ),
          );
        },
        (data) {
          emit(AuthSuccess());
        },
      );
    }

    FutureOr<void> _signInWithGoogle(
        SignInWithGoogleEvent event, Emitter<AuthStates> emit) async {
      emit(AuthLoading());
      final result = await signInWithGoogleUseCase();
      result.fold(
            (failure) => emit(AuthError(errorMessage: failure.messageEn ?? 'An error occurred')),
            (userCredential) => emit(AuthSuccess(user: userCredential.user)),
      );
    }
  }
