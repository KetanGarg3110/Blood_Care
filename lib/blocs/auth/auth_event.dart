part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class AuthInitialEvent extends AuthEvent {}

class LoggedInEvent extends AuthEvent {
  final String email;
  final String password;

  LoggedInEvent({required this.email, required this.password});
}

class LoggedOutEvent extends AuthEvent {}

class RegisterEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String age;
  final String bloodGroup;
  final String phone;
  final String city;
  final double latitude;
  final double longitude;

  RegisterEvent({
    required this.name,
    required this.email,
    required this.password,
    required this.age,
    required this.bloodGroup,
    required this.phone,
    required this.city,
    required this.latitude,
    required this.longitude
  });
}
