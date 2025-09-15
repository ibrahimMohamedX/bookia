import 'package:collection/collection.dart';
import 'package:json_annotation/json_annotation.dart';

import 'data.dart';

part 'password_model.g.dart';

@JsonSerializable()
class PasswordModel {
  Data? data;
  String? message;
  List<dynamic>? error;
  num? status;

  PasswordModel({this.data, this.message, this.error, this.status});

  @override
  String toString() {
    return 'ForgetPassword(data: $data, message: $message, error: $error, status: $status)';
  }

  factory PasswordModel.fromJson(Map<String, dynamic> json) {
    return _$ForgetPasswordModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ForgetPasswordModelToJson(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! PasswordModel) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      data.hashCode ^ message.hashCode ^ error.hashCode ^ status.hashCode;
}
