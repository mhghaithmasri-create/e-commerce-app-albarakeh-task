part of 'user_session_bloc.dart';

@immutable
sealed class UserSessionState {}

final class UserSessionInitial extends UserSessionState {}

class UserFirstTimeState extends UserSessionState {}

class UserAuthenticated extends UserSessionState {}

class UserUnAuth extends UserSessionState {}

final class AuthInitial extends UserSessionState {}

final class AuthSuccess extends UserSessionState {}

final class AuthLoading extends UserSessionState {}

final class AuthError extends UserSessionState {
  final String errorMessage;

  AuthError({required this.errorMessage});
}

// ! this state was writen to show the default flow of switch case in main.dart file
class TempState extends UserSessionState {}
