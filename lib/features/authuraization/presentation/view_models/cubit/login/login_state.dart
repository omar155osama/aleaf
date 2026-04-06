part of 'login_cubit.dart';

 class LoginState {}

final class LoginInitial extends LoginState {}

final class LoginSucessed extends LoginState {}

final class LoginLoading extends LoginState {}

final class LoginFailure extends LoginState {
  final String errMessage;

  LoginFailure({required this.errMessage});
}
