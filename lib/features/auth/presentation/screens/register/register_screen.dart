import 'dart:developer';

import 'package:bookia/component/buttons/main_button.dart';
import 'package:bookia/component/dialogs/loading_dialog.dart';
import 'package:bookia/component/inputs/maintextfield.dart';
import 'package:bookia/component/snackbars/snackbar_method.dart';
import 'package:bookia/core/consts/consts.dart';
import 'package:bookia/core/route/navigation.dart';
import 'package:bookia/core/route/routes.dart';
import 'package:bookia/features/auth/presentation/cubit/auth_cubit_cubit.dart';
import 'package:bookia/features/auth/presentation/widgets/appbar.dart';
import 'package:bookia/features/auth/presentation/widgets/bottombar.dart';
import 'package:bookia/features/auth/presentation/widgets/titlepage.dart';
import 'package:bookia/utils/regex.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late GlobalKey<FormState> formkey;
  late TextEditingController username_controller;
  late TextEditingController email_controller;
  late TextEditingController password_controller;
  late TextEditingController confirmpassword_controller;

  @override
  void dispose() {
    // TODO: implement dispose
    username_controller.dispose();
    email_controller.dispose();
    password_controller.dispose();
    confirmpassword_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    formkey = AuthCubitCubit.get(context).formkey;
    username_controller = AuthCubitCubit.get(context).username;
    email_controller = AuthCubitCubit.get(context).email;
    password_controller = AuthCubitCubit.get(context).password;
    confirmpassword_controller = AuthCubitCubit.get(context).comfirmpassword;
    return BlocListener<AuthCubitCubit, AuthCubitState>(
      listener: (context, state) {
        String? message;
        if (state is AuthCubitLoading) {
          showDialog(context: context, builder: (context) => LoadingDialog());
        }
        if (state is AuthCubitSuccess) {
          NavigationData.pop(context);
          message = state.registerModel?.message;
          ScaffoldMessenger.of(context).showSnackBar(MainSnackBar(message));
          NavigationData.pushWithReplasment(context, Routes.loginScreen);
        } else if (state is AuthCubitFailed) {
          NavigationData.pop(context);

          message = state.message;
          ScaffoldMessenger.of(context).showSnackBar(MainSnackBar(message));
        }
      },
      child: Scaffold(
        appBar: AppBarAuth(),
        bottomNavigationBar: BottomBarAuth(
          stattext: 'Already have an account?',
          linktext: 'Login Now',
          ontap:
              () => NavigationData.pushWithReplasment(
                context,
                Routes.loginScreen,
              ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: ConstData.pagepadding20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageTitleAuth(title: 'Hello! Register to get\nstarted'),
                  Form(
                    key: formkey,
                    child: Column(
                      children: [
                        MainTextField(
                          textcontroller: username_controller,
                          hinttext: 'Full name',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Required Field';
                            }
                            return null;
                          },
                        ),
                        Gap(10),
                        MainTextField(
                          textcontroller: email_controller,
                          hinttext: 'Email',
                          validator: (value) {
                            return RegexData.emailvalidate(value);
                          },
                        ),
                        Gap(10),
                        MainTextField(
                          textcontroller: password_controller,
                          ispass: true,
                          hinttext: 'Password',
                          validator: (value) {
                            return RegexData.passwordvalidate(value);
                          },
                        ),
                        Gap(10),
                        MainTextField(
                          textcontroller: confirmpassword_controller,
                          ispass: true,
                          hinttext: 'Confirm Password',
                          validator: (value) {
                            if (value == '') {
                              return 'Required Field';
                            }
                            if (value != password_controller.text) {
                              // check the value by textcontroller
                              return 'Invalid Password';
                            }
                            return null;
                          },
                        ),
                        Gap(30),
                      ],
                    ),
                  ),
                  MainButton(
                    ontap: () {
                      if (formkey.currentState!.validate() == true) {
                        log('############${username_controller.text}');
                        AuthCubitCubit.get(context).register();
                      }
                    },
                    text: 'Register',
                  ), // push to verification screen
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
