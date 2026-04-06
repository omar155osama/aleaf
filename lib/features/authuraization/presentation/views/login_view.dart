import 'package:aleaf/core/utlis/constant.dart';
import 'package:aleaf/features/authuraization/presentation/view_models/cubit/login/login_cubit.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/login_veiw_body.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: BlocProvider(
        create: (context) => LoginCubit(),
        child: LoginViewBody(),
      ),
    );
  }
}
