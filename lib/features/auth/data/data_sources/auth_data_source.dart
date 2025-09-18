import 'package:dio/dio.dart';
import 'package:movies_app/core/network/end_points.dart';
import 'package:movies_app/features/auth/domain/entities/sign_in_request.dart';
import 'package:movies_app/features/auth/domain/entities/sign_up_request.dart';

abstract class AuthInterfaceDataSource {
  Future<Response> signIn(SignInRequest data);

  Future<Response> signUp(SignUpRequest data);
}

class RemoteAuthDataSource implements AuthInterfaceDataSource {

  final Dio _dio;
  RemoteAuthDataSource(this._dio);

  @override
  Future<Response> signIn(SignInRequest data) async {
    return await _dio.post(
      EndPoints.signIn,
      data: data.toJson(),
    );
  }

  @override
  Future<Response> signUp(SignUpRequest data) async {
    // --- ADD THIS BLOCK ---
    print("--- 🚀 Sending Sign-Up Request ---");
    print("Endpoint: ${EndPoints.signUp}");
    print("Data: ${data.toJson()}");
    // --- END OF BLOCK ---

    return await _dio.post(
      EndPoints.signUp,
      data: data.toJson(),
    );
  }
}
