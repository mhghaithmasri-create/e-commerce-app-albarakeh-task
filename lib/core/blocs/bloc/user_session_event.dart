part of 'user_session_bloc.dart';

@immutable
sealed class UserSessionEvent {}

class UserSessionCheckStatus extends UserSessionEvent {}

class CompleteOnboarding extends UserSessionEvent {}

class LoginEvent extends UserSessionEvent {
  final LoginModel loginModel;

  LoginEvent({required this.loginModel});
}

class Signout extends UserSessionEvent {}
