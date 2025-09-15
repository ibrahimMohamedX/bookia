import 'dart:developer';

import 'package:bookia/core/services/api/api_consts.dart';
import 'package:bookia/core/services/api/dio_provider.dart';
import 'package:bookia/core/services/api/endpoints.dart';
import 'package:bookia/features/auth/data/models/password/password_model.dart';
import 'package:bookia/features/auth/data/models/login/login.dart';
import 'package:bookia/features/auth/data/models/register/register_model.dart';
import 'package:bookia/features/auth/data/models/request/auth_params.dart';
import 'package:dio/dio.dart';

class AuthRepo {
  // login mehtod
  static Future? login(AuthParams params) async {
    try {
      Response response = await DioProvider.post(
        endpoint: Endpoints.login,
        data: params.tojson(),
      );
      if (response.statusCode == 200) {
        LoginModel result = LoginModel.fromJson(response.data);
        // cache in sherdprefrence
        return result;
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (e.response!.statusCode == 422) {
        String result = e.response?.data[ApiConsts.errors][ApiConsts.email][0];
        log(e.response!.extra.toString());
        log(e.response!.data.toString());
        return result;
      } else {
        log('there is error will login: $e');
        String result = 'there is error will login ${e.toString()}';
        return result;
      }
    }
  }

  // register
  static Future? Register(AuthParams params) async {
    try {
      Response response = await DioProvider.post(
        endpoint: Endpoints.register,
        data: params.tojson(),
      );
      if (response.statusCode == 201) {
        RegisterModel result = RegisterModel.fromJson(response.data);
        // cache in sherdprefrence
        return result;
      }
    } on DioException catch (e) {
      if (e.response!.statusCode == 422) {
        String result = e.response?.data[ApiConsts.errors][ApiConsts.email][0];
        return result;
      } else {
        log('there is error will Register: $e');
        String result = 'there is error will Register ${e.toString()}';
        return result;
      }
    }
  }

  // forget password
  static Future? ForgetPassword(AuthParams params) async {
    try {
      Response response = await DioProvider.post(
        endpoint: Endpoints.forgetpassword,
        data: params.tojson(),
      );

      if (response.data != null) {
        if (response.statusCode == 200) {
          PasswordModel result = PasswordModel.fromJson(response.data);
          return result;
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        String result = e.response?.data[ApiConsts.errors][ApiConsts.email][0];
        return result;
      } else {
        log('there is error will Send Email: $e');
        String result = 'there is error will Send Email ${e.toString()}';
        return result;
      }
    }
  }

  // check otp code
  static Future? checkOtpCode(AuthParams params) async {
    try {
      Response response = await DioProvider.post(
        endpoint: Endpoints.check_otp_code,
        data: params.tojson(),
      );
      if (response.data != null) {
        if (response.statusCode == 200) {
          PasswordModel result = PasswordModel.fromJson(response.data);
          return result;
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        String result = e.response?.data[ApiConsts.message];
        return result;
      } else {
        log('there is error will check code: $e');
        String result = 'there is error will check code ${e.toString()}';
        return result;
      }
    }
  }

  // reset password
  static Future? reset_password(AuthParams params) async {
    try {
      Response response = await DioProvider.post(
        endpoint: Endpoints.resetpassword,
        data: params.tojson(),
      );

      if (response.data != null) {
        if (response.statusCode == 200) {
          PasswordModel result = PasswordModel.fromJson(response.data);
          return result;
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 422) {
        String result = e.response?.data[ApiConsts.message];
        return result;
      } else {
        log('there is error will reset password: $e');
        String result = 'there is error will reset password: ${e.toString()}';
        return result;
      }
    }
  }
}
