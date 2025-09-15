part of 'auth_cubit_cubit.dart';

@immutable
sealed class AuthCubitState {}

final class AuthCubitInitial extends AuthCubitState {}

final class AuthCubitLoading extends AuthCubitState {}

final class AuthCubitSuccess extends AuthCubitState {
  final LoginModel? loginSuccess;
  final RegisterModel? registerModel;
  final PasswordModel? forgetPasswordModel;
  AuthCubitSuccess({
    this.registerModel,
    this.loginSuccess,
    this.forgetPasswordModel,
  });
}

final class AuthCubitFailed extends AuthCubitState {
  final String? message;

  AuthCubitFailed({required this.message});
}
