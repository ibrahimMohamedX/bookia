import 'dart:developer';

import 'package:bookia/features/auth/data/models/password/password_model.dart';
import 'package:bookia/features/auth/data/models/login/login.dart';
import 'package:bookia/features/auth/data/models/register/register_model.dart';
import 'package:bookia/features/auth/data/models/request/auth_params.dart';
import 'package:bookia/features/auth/data/repo/auth_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_cubit_state.dart';

class AuthCubitCubit extends Cubit<AuthCubitState> {
  AuthCubitCubit() : super(AuthCubitInitial());

  static AuthCubitCubit get(context) =>
      BlocProvider.of<AuthCubitCubit>(context);

  var formkey = GlobalKey<FormState>();
  var username = TextEditingController();
  var email = TextEditingController();
  var password = TextEditingController();
  var comfirmpassword = TextEditingController();
  var otp_code = '';

  // login
  login() async {
    emit(AuthCubitLoading());
    var params = AuthParams(email: email.text, password: password.text);

    dynamic result = await AuthRepo.login(params);
    if (result != null) {
      if (result is LoginModel) {
        emit(AuthCubitSuccess(loginSuccess: result));
      } else if (result is String) {
        emit(AuthCubitFailed(message: result));
      } else {
        emit(AuthCubitFailed(message: 'Login Failed'));
      }
    } else {
      return emit(AuthCubitFailed(message: 'Null'));
    }
  }

  // register
  register() async {
    emit(AuthCubitLoading());
    var params = AuthParams(
      name: username.text,
      email: email.text,
      password: password.text,
      password_confirmation: comfirmpassword.text,
    );

    dynamic result = await AuthRepo.Register(params);
    if (result != null) {
      log(result.toString());
      if (result is RegisterModel) {
        emit(AuthCubitSuccess(registerModel: result));
      } else if (result is String) {
        emit(AuthCubitFailed(message: result));
      } else {
        emit(AuthCubitFailed(message: 'Register Faild'));
      }
    } else {
      return emit(AuthCubitFailed(message: 'Null'));
    }
  }

  // forget password
  forgetPassword() async {
    emit(AuthCubitLoading());
    var params = AuthParams(email: email.text);
    dynamic result = await AuthRepo.ForgetPassword(params);

    if (result != null) {
      if (result is PasswordModel) {
        emit(AuthCubitSuccess(forgetPasswordModel: result));
      } else if (result is String) {
        emit(AuthCubitFailed(message: result));
      } else {
        emit(AuthCubitFailed(message: 'Can\'t send email right now'));
      }
    } else {
      return emit(AuthCubitFailed(message: 'Null'));
    }
  }

  // check otp code
  check_otp_code() async {
    emit(AuthCubitLoading());

    var params = AuthParams(otp_code: otp_code);

    dynamic result = await AuthRepo.checkOtpCode(params);

    if (result != null) {
      if (result is PasswordModel) {
        emit(AuthCubitSuccess(forgetPasswordModel: result));
      } else if (result is String) {
        emit(AuthCubitFailed(message: result));
      } else {
        emit(AuthCubitFailed(message: 'Can\'t send code right now'));
      }
    } else {
      emit(AuthCubitFailed(message: 'Null'));
    }
  }

  // reset password
  reset_password() async {
    emit(AuthCubitLoading());
    AuthParams params = AuthParams(
      otp_code: otp_code,
      password: password.text,
      password_confirmation: comfirmpassword.text,
    );

    dynamic result = await AuthRepo.reset_password(params);

    if (result != null) {
      if (result is PasswordModel) {
        emit(AuthCubitSuccess(forgetPasswordModel: result));
      } else if (result is String) {
        emit(AuthCubitFailed(message: result));
      } else {
        emit(AuthCubitFailed(message: 'Can\'t reset password right now'));
      }
    } else {
      emit(AuthCubitFailed(message: 'NUll'));
    }
  }
}
