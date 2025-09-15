import 'dart:developer';

import 'package:bookia/component/buttons/main_button.dart';
import 'package:bookia/component/dialogs/loading_dialog.dart';
import 'package:bookia/component/snackbars/snackbar_method.dart';
import 'package:bookia/core/consts/consts.dart';
import 'package:bookia/core/route/navigation.dart';
import 'package:bookia/core/route/routes.dart';
import 'package:bookia/features/auth/presentation/cubit/auth_cubit_cubit.dart';
import 'package:bookia/features/auth/presentation/widgets/appbar.dart';
import 'package:bookia/features/auth/presentation/widgets/bottombar.dart';
import 'package:bookia/features/auth/presentation/widgets/otp_widget.dart';
import 'package:bookia/features/auth/presentation/widgets/titlepage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubitCubit, AuthCubitState>(
      listener: (context, state) {
        if (state is AuthCubitLoading) {
          showDialog(context: context, builder: (context) => LoadingDialog());
        } else if (state is AuthCubitSuccess) {
          NavigationData.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(MainSnackBar(state.forgetPasswordModel?.message));
          NavigationData.pushTo(context, Routes.newPasswordScreen);
        } else if (state is AuthCubitFailed) {
          NavigationData.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(MainSnackBar(state.message));
        }
      },
      child: Scaffold(
        appBar: AppBarAuth(),
        bottomNavigationBar: BottomBarAuth(
          ontap: () => log(AuthCubitCubit.get(context).email.toString()),
          // ontap: () => AuthCubitCubit.get(context).forgetPassword(),
          stattext: 'Didn’t received code?',
          linktext: 'Resend',
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: ConstData.pagepadding20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageTitleAuth(
                    title: 'OTP Verification',
                    description:
                        'Enter the verification code we just sent on your email address.',
                  ),

                  // otp widget
                  OtpWidget(
                    onCompleted: (value) {
                      AuthCubitCubit.get(context).otp_code = value;
                    },
                  ),
                  Gap(40),
                  MainButton(
                    text: 'Verify',
                    ontap: () => AuthCubitCubit.get(context).check_otp_code(),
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
