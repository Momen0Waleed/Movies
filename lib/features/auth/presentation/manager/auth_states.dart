part of 'auth_bloc.dart';

abstract class AuthStates {}

class AuthInitial extends AuthStates {}

class AuthLoading extends AuthStates {}

class AuthSuccess extends AuthStates {
  final User? user;

  AuthSuccess({this.user});
}

class AuthError extends AuthStates {
  final String errorMessage;

  AuthError({required this.errorMessage});
}
