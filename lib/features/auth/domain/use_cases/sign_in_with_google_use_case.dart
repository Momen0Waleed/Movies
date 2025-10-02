import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/core/failures/failure.dart';
import 'package:movies_app/features/auth/domain/repositories/auth_repo.dart';

class SignInWithGoogleUseCase {
  final AuthRepo authRepo;

  SignInWithGoogleUseCase(this.authRepo);

  Future<Either<Failure, UserCredential>> call() {
    return authRepo.signInWithGoogle();
  }
}
