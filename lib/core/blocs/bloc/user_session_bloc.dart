import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:e_commerce/core/services/user_session_service.dart';
import 'package:e_commerce/models/login_model.dart';
import 'package:e_commerce/services/auth_service.dart';
part 'user_session_event.dart';
part 'user_session_state.dart';

class UserSessionBloc extends Bloc<UserSessionEvent, UserSessionState> {
  UserSessionService userSessionService;
  AuthService authService;
  UserSessionBloc(this.userSessionService, this.authService)
    : super(UserSessionInitial()) {
    on<UserSessionCheckStatus>((event, emit) async {
      await Future.delayed(Duration(seconds: 3));
      if (userSessionService.isFirstTimeOpen()) {
        emit(UserFirstTimeState());
      } else {
        if (userSessionService.isAuthenticated()) {
          emit(UserAuthenticated());
        } else {
          emit(UserUnAuth());
        }
      }
    });

    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      bool isLogged = await authService.login(loginModel: event.loginModel);
      emit(
        isLogged
            ? AuthSuccess()
            : AuthError(
                errorMessage:
                    "failed to login, plesae check your information and try again...",
              ),
      );
    });

    on<CompleteOnboarding>((event, emit) {
      userSessionService.completeOnboarding();
      emit(UserUnAuth());
    });

    on<Signout>((event, emit) {
      userSessionService.clearToken();
      emit(UserUnAuth());
    });
  }
}
