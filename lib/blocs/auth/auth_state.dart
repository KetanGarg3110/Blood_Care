part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitialState extends AuthState {}

abstract class AuthActionState extends AuthState {}

class AuthLoadingState extends AuthActionState {}

class AuthAuthenticatedState extends AuthActionState {}

class AuthUnauthenticatedState extends AuthActionState {
  final String message;
  AuthUnauthenticatedState(this.message);
}