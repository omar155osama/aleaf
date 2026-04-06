import 'package:aleaf/features/authuraization/presentation/view_models/cubit/signup/signup_cubit.dart';
import 'package:aleaf/features/authuraization/presentation/views/login_view.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/button_widget.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/google_signup_widget.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/or_dvider_widget.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/text_switch_widget.dart';
import 'package:aleaf/features/authuraization/presentation/views/widget/textfeild_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupViewBody extends StatefulWidget {
  const SignupViewBody({super.key});

  @override
  State<SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<SignupViewBody> {
  int? phone;
  String? username;
  String? email;
  String? password;
  String? confirmPassword;
  TextEditingController passwordController = TextEditingController();
  bool isloading = false;
  GlobalKey<FormState> key = GlobalKey();

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignupCubit, SignupState>(
      listener: (context, state) {
        if (state is SignupLoading) {
          isloading = true;
        } else if (state is SignupSucessed) {
          isloading = false;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return LoginView();
              },
            ),
          );
        } else if (state is SignupFailure) {
          isloading = false;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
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
                      hint: "Username",
                      icon: Icons.person,
                      label: 'Username',
                      onSaved: (data) {
                        username = data;
                      },
                    ),
                    TextFeildWidget(
                      keyboardType: TextInputType.phone,
                      hint: "Phone Number",
                      icon: Icons.phone,
                      label: 'Phone Number',
                      onSaved: (data) {
                        phone = int.parse(data!);
                      },
                    ),
                    TextFeildWidget(
                      keyboardType: TextInputType.emailAddress,
                      hint: "E-mail",
                      icon: Icons.email,
                      label: 'E-mail',
                      onSaved: (data) {
                        email = data;
                      },
                    ),
                    TextFeildWidget(
                      controller: passwordController,
                      hint: "Password",
                      isPassword: true,
                      label: 'Password',
                      onSaved: (data) {
                        password = data;
                      },
                    ),
                    TextFeildWidget(
                      confirmPasswordValidator: true,
                      hint: "Confirm Password",
                      isPassword: true,
                      label: 'Confirm Password',
                      onSaved: (data) {
                        confirmPassword = data;
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "required filled";
                        } else if (value != passwordController.text) {
                          return "password should match";
                        } else {
                          return null;
                        }
                      },
                    ),
                    ButtonWidget(
                      buttonName: "Sign up",
                      onPressed: () {
                        if (key.currentState!.validate()) {
                          key.currentState!.save();
                          BlocProvider.of<SignupCubit>(context).emailSignup(
                            email: email!,
                            password: password!,
                            name: username!,
                            phone: phone!,
                          );
                        }
                      },
                    ),
                    SizedBox(height: 20),
                    OrDviderWidget(),
                    SizedBox(height: 20),
                    GoogleSignupWidget(
                      googleFun: () {
                        BlocProvider.of<SignupCubit>(
                          context,
                        ).signInWithGoogle(context);
                      },
                      facebookFun: () {
                        BlocProvider.of<SignupCubit>(
                          context,
                        ).signInWithFacebook(context);
                      },
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: TextSwitchWidget(
                        text1: "Don't have an account ?",
                        text2: "Login",
                        ontap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return LoginView();
                              },
                            ),
                          );
                        },
                      ),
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
