import 'package:api/api.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/auth/auth_events.dart';
import 'package:repository/auth/auth_states.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthCalls authCalls;

  AuthBloc({required this.authCalls}) : super(LoadingAuthState()) {
    on<LoginEvent>((event, emit) async {
      emit(LoadingAuthState());
      try {
        final Login user = await authCalls.login(event.info);
        print(user.data.user.firstName);
        emit(LoggedInState(user: user));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(AuthErrorState(message: e.message, status: e.status));
        }
      }
    });
    on<RegisterEvent>((event, emit) async {
      emit(LoadingAuthState());
      try {
        final Register user = await authCalls.register(event.info);
        emit(RegisteredState(user: user));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(AuthErrorState(message: e.message, status: e.status));
        }
      }
    });
    on<ForgotPassword>((event, emit) async {
      emit(LoadingAuthState());
      try {
        final Common response = await authCalls.forgotPassword(event.info);
        emit(AuthRequestCompletedState(
            status: response.status, message: response.message));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(AuthErrorState(message: e.message, status: e.status));
        }
      }
    });
    on<ChangePassword>((event, emit) async {
      emit(LoadingAuthState());
      try {
        final Common response =
            await authCalls.changePassword(event.token, event.info);
        emit(
          AuthRequestCompletedState(
            status: response.status,
            message: response.message,
          ),
        );
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(AuthErrorState(message: e.message, status: e.status));
        }
        {
          rethrow;
        }
      }
    });
    on<DeleteAccount>((event, emit) async {
      emit(LoadingAuthState());
      try {
        final Common response = await authCalls.deleteAccount(event.token);
        emit(
          AuthRequestCompletedState(
            status: response.status,
            message: response.message,
          ),
        );
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(AuthErrorState(message: e.message, status: e.status));
        }
      }
    });
    on<VerifyAccount>(
      (event, emit) async {
        emit(LoadingAuthState());
        try {
          final Common response = await authCalls.verifyAccount(event.info);
          emit(
            AuthRequestCompletedState(
              status: response.status,
              message: response.message,
            ),
          );
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(AuthErrorState(message: e.message, status: e.status));
          }
        }
      },
    );
    on<ResetPassword>(
      (event, emit) async {
        emit(LoadingAuthState());
        try {
          final Common response = await authCalls.resetPassword(event.info);
          emit(
            AuthRequestCompletedState(
              status: response.status,
              message: response.message,
            ),
          );
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(AuthErrorState(message: e.message, status: e.status));
          }
        }
      },
    );
    on<ResendOtp>((event, emit) async {
      emit(LoadingAuthState());
      try {
        final Common response = await authCalls.resendOtp(event.verificationType, event.token);
        emit(
          AuthRequestCompletedState(
            status: response.status,
            message: response.message,
          ),
        );
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(AuthErrorState(message: e.message, status: e.status));
        }
      }
    });
  }
}
