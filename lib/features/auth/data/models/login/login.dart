import 'package:collection/collection.dart';
import 'package:json_annotation/json_annotation.dart';

import 'data.dart';

part 'login.g.dart';

@JsonSerializable()
class LoginModel {
  Data? data;
  String? message;
  List<dynamic>? error;
  num? status;

  LoginModel({this.data, this.message, this.error, this.status});

  @override
  String toString() {
    return 'Login(data: $data, message: $message, error: $error, status: $status)';
  }

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginModelToJson(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! LoginModel) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      data.hashCode ^ message.hashCode ^ error.hashCode ^ status.hashCode;
}
