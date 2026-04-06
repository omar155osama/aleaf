import 'package:aleaf/core/utlis/constant.dart';
import 'package:aleaf/features/authuraization/presentation/view_models/cubit/signup/signup_cubit.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/signup_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: BlocProvider(
        create: (context) => SignupCubit(),
        child: SignupViewBody(),
      ),
    );
  }
}
