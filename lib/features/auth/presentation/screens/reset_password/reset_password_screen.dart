import 'package:bookia/component/buttons/main_button.dart';
import 'package:bookia/component/dialogs/loading_dialog.dart';
import 'package:bookia/component/inputs/maintextfield.dart';
import 'package:bookia/component/snackbars/snackbar_method.dart';
import 'package:bookia/core/consts/consts.dart';
import 'package:bookia/core/route/navigation.dart';
import 'package:bookia/core/route/routes.dart';
import 'package:bookia/features/auth/presentation/cubit/auth_cubit_cubit.dart';
import 'package:bookia/features/auth/presentation/widgets/appbar.dart';
import 'package:bookia/features/auth/presentation/widgets/titlepage.dart';
import 'package:bookia/utils/regex.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  late GlobalKey<FormState> formkey;
  late TextEditingController password_controller;
  late TextEditingController confirm_password_controller;

  @override
  void dispose() {
    // TODO: implement dispose
    password_controller.dispose();
    confirm_password_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    formkey = AuthCubitCubit.get(context).formkey;
    password_controller = AuthCubitCubit.get(context).password;
    confirm_password_controller = AuthCubitCubit.get(context).comfirmpassword;
    return BlocListener<AuthCubitCubit, AuthCubitState>(
      listener: (context, state) {
        if (state is AuthCubitLoading) {
          showDialog(context: context, builder: (context) => LoadingDialog());
        } else if (state is AuthCubitSuccess) {
          NavigationData.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(MainSnackBar(state.forgetPasswordModel?.message));
          NavigationData.pushTo(context, Routes.congratsScreen);
        } else if (state is AuthCubitFailed) {
          NavigationData.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(MainSnackBar(state.message));
        }
      },
      child: Scaffold(
        appBar: AppBarAuth(),
        body: SingleChildScrollView(
          padding: ConstData.pagepadding20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PageTitleAuth(
                title: 'Create new password',
                description:
                    'Your new password must be unique from those previously used.',
              ),
              Form(
                key: formkey,
                child: Column(
                  children: [
                    MainTextField(
                      textcontroller: password_controller,
                      hinttext: 'New Password',
                      validator: (value) {
                        RegexData.emailvalidate(value);
                        return null;
                      },
                    ),
                    Gap(10),
                    MainTextField(
                      textcontroller: confirm_password_controller,
                      hinttext: 'Confirm Passwrod',
                      validator: (value) {
                        if (value == '') {
                          return 'Required Field';
                        }
                        if (value != password_controller.text) {
                          // check the pass by textcontroll
                          return 'Invalid Password';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              Gap(40),
              MainButton(
                text: 'Reset Password',
                ontap: () => AuthCubitCubit.get(context).reset_password(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
