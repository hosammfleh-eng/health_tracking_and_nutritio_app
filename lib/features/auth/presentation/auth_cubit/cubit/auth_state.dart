class AuthState {}

final class AuthInitial extends AuthState {}

final class SignupLoadingState extends AuthState {}

final class SignupSuccessState extends AuthState {}

final class SignupFailuerState extends AuthState {
  final String errMessage;

  SignupFailuerState({required this.errMessage});
}

final class SigninLoadingState extends AuthState {}

final class SigninSuccessState extends AuthState {}

final class SigninFailuerState extends AuthState {
  final String errMessage;

  SigninFailuerState({required this.errMessage});
}

final class TermsAndConditionUpdateState extends AuthState {}

final class ObscurePasswordTextUpdateState extends AuthState {}

final class ResetPasswordLoadingState extends AuthState {}

final class ResetPasswordSuccessState extends AuthState {}

final class ResetPasswordFailuerState extends AuthState {
  final String errMessage;

  ResetPasswordFailuerState({required this.errMessage});
}
