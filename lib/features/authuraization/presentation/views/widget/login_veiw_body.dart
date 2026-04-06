import 'package:aleaf/features/authuraization/presentation/view_models/cubit/login/login_cubit.dart';
import 'package:aleaf/features/authuraization/presentation/views/signup_view.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/button_widget.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/google_signup_widget.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/or_dvider_widget.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/text_switch_widget.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/textfeild_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  String? email;

  String? password;

  bool isloading = false;
  GlobalKey<FormState> key = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginLoading) {
          isloading = true;
        } else if (state is LoginSucessed) {
          isloading = false;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return SignupView();
              },
            ),
          );
        } else if (state is LoginFailure) {
          isloading = false;
          SnackBar(content: Text(state.errMessage));
        }
      },
      builder: (context, state) {
        return Form(
          key: key,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      child: Image(
                        image: AssetImage('assets/black_on_trans.png'),
                        height: 250,
                      ),
                    ),

                    TextFeildWidget(
                      hint: "E-mail",
                      icon: Icons.email,
                      label: 'E-mail',
                      onSaved: (data) {
                        email = data;
                      },
                    ),
                    TextFeildWidget(
                      hint: "Password",
                      isPassword: true,
                      label: 'Password',
                      onSaved: (data) {
                        password = data;
                      },
                    ),
                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "forget your password ?",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    ButtonWidget(
                      buttonName: "Sign in",
                      onPressed: () {
                        if (key.currentState!.validate()) {
                          key.currentState!.save();
                          BlocProvider.of<LoginCubit>(
                            context,
                          ).emailLogin(email: email!, password: password!);
                        }
                      },
                    ),
                    SizedBox(height: 20),
                    OrDviderWidget(),
                    SizedBox(height: 20),
                    GoogleSignupWidget(
                      googleFun: () {
                        BlocProvider.of<LoginCubit>(
                          context,
                        ).signInWithGoogle(context);
                      },
                      facebookFun: () {
                        BlocProvider.of<LoginCubit>(
                          context,
                        ).signInWithGoogle(context);
                      },
                    ),
                    SizedBox(height: 20),
                    TextSwitchWidget(
                      text1: 'Already have an account ?',
                      text2: 'SignUp',
                      ontap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return SignupView();
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
