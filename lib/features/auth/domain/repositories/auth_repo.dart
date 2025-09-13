import 'package:dartz/dartz.dart';
import 'package:movies_app/core/failures/failure.dart';
import 'package:movies_app/features/auth/domain/entities/sign_in_request.dart';
import 'package:movies_app/features/auth/domain/entities/sign_up_request.dart';

abstract class AuthRepo {
  Future<Either<Failure, bool>> signIn(SignInRequest data);
  Future<Either<Failure, bool>> signUp(SignUpRequest data);
}
