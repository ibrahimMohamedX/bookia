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

class ForgotpasswordScreen extends StatefulWidget {
  const ForgotpasswordScreen({super.key});

  @override
  State<ForgotpasswordScreen> createState() => _ForgotpasswordScreenState();
}

class _ForgotpasswordScreenState extends State<ForgotpasswordScreen> {
  late GlobalKey<FormState> formkey;
  late TextEditingController email_controller;

  @override
  void dispose() {
    // TODO: implement dispose
    email_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    formkey = AuthCubitCubit.get(context).formkey;
    email_controller = AuthCubitCubit.get(context).email;
    return BlocListener<AuthCubitCubit, AuthCubitState>(
      listener: (context, state) {
        if (state is AuthCubitLoading) {
          showDialog(context: context, builder: (context) => LoadingDialog());
        } else if (state is AuthCubitSuccess) {
          String? message = state.forgetPasswordModel?.message;
          NavigationData.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(MainSnackBar(message));
          NavigationData.pushTo(context, Routes.otpScreen);
        } else if (state is AuthCubitFailed) {
          String? message = state.message;
          NavigationData.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(MainSnackBar(message));
        }
      },
      child: Scaffold(
        appBar: AppBarAuth(),
        bottomNavigationBar: BottomBarAuth(
          stattext: 'Remember Password?',
          linktext: 'Login',
          ontap: () => NavigationData.pop(context),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: ConstData.pagepadding20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageTitleAuth(
                    title: 'Forgot Password?',
                    description:
                        'Don\'t worry! It occurs. Please enter the email address linked with your account.',
                  ),
                  Form(
                    key: formkey,
                    child: MainTextField(
                      textcontroller: email_controller,
                      hinttext: 'Enter Your Email',
                      validator: (value) {
                        RegexData.emailvalidate(value);
                        return null;
                      },
                    ),
                  ),
                  Gap(40),
                  MainButton(
                    text: 'Send Code',
                    ontap: () => AuthCubitCubit.get(context).forgetPassword(),
                  ), // go to otp screen
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
