import 'package:bookia/component/buttons/main_button.dart';
import 'package:bookia/component/dialogs/loading_dialog.dart';
import 'package:bookia/component/inputs/maintextfield.dart';
import 'package:bookia/component/snackbars/snackbar_method.dart';
import 'package:bookia/core/consts/assets.dart';
import 'package:bookia/core/consts/consts.dart';
import 'package:bookia/core/route/navigation.dart';
import 'package:bookia/core/route/routes.dart';
import 'package:bookia/features/auth/presentation/cubit/auth_cubit_cubit.dart';
import 'package:bookia/features/auth/presentation/widgets/appbar.dart';
import 'package:bookia/features/auth/presentation/widgets/bottombar.dart';
import 'package:bookia/features/auth/presentation/widgets/titlepage.dart';
import 'package:bookia/utils/regex.dart';
import 'package:bookia/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late GlobalKey<FormState> formkey;
  late TextEditingController email_controller;
  late TextEditingController passwrod_controller;

  @override
  void dispose() {
    // TODO: implement dispose
    email_controller.dispose();
    passwrod_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    formkey = AuthCubitCubit.get(context).formkey;
    email_controller = AuthCubitCubit.get(context).email;
    passwrod_controller = AuthCubitCubit.get(context).password;
    return BlocListener<AuthCubitCubit, AuthCubitState>(
      listener: (context, state) {
        String? message;
        if (state is AuthCubitLoading) {
          showDialog(context: context, builder: (context) => LoadingDialog());
        }
        if (state is AuthCubitSuccess) {
          NavigationData.pop(context);
          message = state.loginSuccess!.message;
          ScaffoldMessenger.of(context).showSnackBar(MainSnackBar(message));
          // push to home
        } else if (state is AuthCubitFailed) {
          NavigationData.pop(context);
          message = state.message;
          ScaffoldMessenger.of(context).showSnackBar(MainSnackBar(message));
        }
      },
      child: Scaffold(
        appBar: AppBarAuth(),
        bottomNavigationBar: BottomBarAuth(
          ontap:
              () => NavigationData.pushWithReplasment(
                context,
                Routes.registerScreen,
              ),
          stattext: 'Don’t have an account?',
          linktext: 'Register Now',
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: ConstData.pagepadding20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageTitleAuth(
                    title: 'Welcome back! Glad\nto see you, Again!',
                  ),
                  Form(
                    key: formkey,
                    child: Column(
                      children: [
                        MainTextField(
                          textcontroller: email_controller,
                          hinttext: 'Enter your email',
                          validator: (value) {
                            return RegexData.emailvalidate(value);
                          },
                        ),
                        Gap(15),
                        MainTextField(
                          textcontroller: passwrod_controller,
                          hinttext: 'Enter your password',
                          ispass: true,
                          validator: (value) {
                            return RegexData.passwordvalidate(value);
                          },
                        ),
                        Gap(10),
                        InkWell(
                          onTap:
                              () => NavigationData.pushTo(
                                context,
                                Routes.forgotpasswordScreen,
                              ),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'Forgot Password?',
                              style: StyleData.DarkGray14,
                            ),
                          ),
                        ),
                        Gap(30),
                        MainButton(
                          text: 'Login',
                          ontap: () async {
                            if (AuthCubitCubit.get(
                              context,
                            ).formkey.currentState!.validate()) {
                              AuthCubitCubit.get(context).login();
                            }
                          },
                        ),
                        Gap(35),
                        Row(
                          spacing: 15,
                          children: [
                            Expanded(child: Divider()),
                            Text('Or Login with', style: StyleData.DarkGray14),
                            Expanded(child: Divider()),
                          ],
                        ),
                        Gap(20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SvgPicture.asset(
                              AssetsData.FacebookIcon_svg,
                              width: 105,
                              height: 56,
                            ),
                            SvgPicture.asset(
                              AssetsData.GoogleIcon_svg,
                              width: 105,
                              height: 56,
                            ),
                            SvgPicture.asset(
                              AssetsData.AppleIcon_svg,
                              width: 105,
                              height: 56,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
