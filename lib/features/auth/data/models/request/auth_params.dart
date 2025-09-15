import 'package:bookia/core/services/api/api_consts.dart';

class AuthParams {
  final String? name;
  final String? email;
  final String? password;
  final String? password_confirmation;
  final String? otp_code;

  AuthParams({
    this.name,
    this.email,
    this.password,
    this.password_confirmation,
    this.otp_code,
  });

  Map<String, dynamic> tojson() {
    return {
      ApiConsts.name: name,
      ApiConsts.email: email,
      ApiConsts.password: password,
      ApiConsts.password_confirmation: password_confirmation,
    };
  }
}
