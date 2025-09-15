import 'package:collection/collection.dart';
import 'package:json_annotation/json_annotation.dart';

import 'data.dart';

part 'register_model.g.dart';

@JsonSerializable()
class RegisterModel {
  Data? data;
  String? message;
  List<dynamic>? error;
  num? status;

  RegisterModel({this.data, this.message, this.error, this.status});

  @override
  String toString() {
    return 'RegisterModel(data: $data, message: $message, error: $error, status: $status)';
  }

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return _$RegisterModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RegisterModelToJson(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! RegisterModel) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      data.hashCode ^ message.hashCode ^ error.hashCode ^ status.hashCode;
}
