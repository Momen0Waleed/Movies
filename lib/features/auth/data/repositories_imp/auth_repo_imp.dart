import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/core/enums/response_status.dart';
import 'package:movies_app/core/failures/failure.dart';
import 'package:movies_app/core/failures/server_failure.dart';
import 'package:movies_app/features/auth/data/data_sources/auth_data_source.dart';
import 'package:movies_app/features/auth/domain/entities/sign_in_request.dart';
import 'package:movies_app/features/auth/domain/entities/sign_up_request.dart';
import 'package:movies_app/features/auth/domain/repositories/auth_repo.dart';

class AuthRepoImp implements AuthRepo {


  final AuthInterfaceDataSource _authInterfaceDataSource;

  AuthRepoImp(this._authInterfaceDataSource);

  @override
  Future<Either<Failure, bool>> signIn(SignInRequest data) async {
    try {
      final response = await _authInterfaceDataSource.signIn(data);

      if (response.statusCode == 200) {
        /// TODO: Save token on shared preferences
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            statusCode: response.statusCode.toString(),
            message: response.data["message"],
          ),
        );
      }
    } on DioException catch (dioException) {
      return Left(
        ServerFailure(
          statusCode: dioException.response?.statusCode.toString() ?? "",
          message:
              dioException.response?.data?["message"] ??
              "Network error occurred. Please try again.",
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> signUp(SignUpRequest data) async {
    try {
      final response = await _authInterfaceDataSource.signUp(data);

      // --- ADD THIS BLOCK ---
      print("--- ✅ Sign-Up Response Received ---");
      print("Status Code: ${response.statusCode}");
      print("Response Data: ${response.data}");
      // --- END OF BLOCK ---

      if (response.statusCode == 201) {
        return const Right(true);
      } else {
        return Left(
          ServerFailure(
            statusCode: response.statusCode.toString(),
            message: response.data["message"],
          ),
        );
      }
    } on DioException catch (dioException) {
      // --- ADD THIS BLOCK ---
      print("--- ❌ Sign-Up Network Error (DioException) ---");
      print("Error Message: ${dioException.message}");
      print("Error Response: ${dioException.response?.data}");
      print("Error Status Code: ${dioException.response?.statusCode}");
      // --- END OF BLOCK ---
      final dynamic errorData = dioException.response?.data?["message"];
      String errorMessage;

      if (errorData is List && errorData.isNotEmpty) {
        // If the error is a list, take the first message.
        errorMessage = errorData[0].toString();
      } else if (errorData is String) {
        // If it's already a string, use it directly.
        errorMessage = errorData;
      } else {
        // Fallback for any other case.
        errorMessage = "Network error occurred. Please try again.";
      }

      return Left(
        ServerFailure(
          statusCode: dioException.response?.statusCode.toString() ?? "",
          message: errorMessage,
        ),
      );
      // return Left(ServerFailure(
      //   statusCode: dioException.response?.statusCode.toString() ?? "",
      //   message: dioException.response?.data?["message"] ?? "Network error occurred. Please try again.",
      //
      // ));
    }
  }

  @override
  Future<Either<Failure, UserCredential>> signInWithGoogle() async {
    try {
      final userCredential = await _authInterfaceDataSource.signInWithGoogle();
      return Right(userCredential);
    } catch (e) {
      return Left(ServerFailure(statusCode: '500', messageEn: e.toString()));
    }
  }
}
