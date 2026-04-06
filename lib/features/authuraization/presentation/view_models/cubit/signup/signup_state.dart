part of 'signup_cubit.dart';

class SignupState {}

final class SignupInitial extends SignupState {}

final class SignupSucessed extends SignupState {}

final class SignupLoading extends SignupState {}

final class SignupFailure extends SignupState {
  final String errMessage;

  SignupFailure({required this.errMessage});
}
