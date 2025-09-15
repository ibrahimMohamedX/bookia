import 'package:collection/collection.dart';
import 'package:json_annotation/json_annotation.dart';

part 'data.g.dart';

@JsonSerializable()
class Data {
  num? id;
  String? name;
  String? email;
  dynamic address;
  dynamic city;
  dynamic phone;
  @JsonKey(name: 'email_verified')
  bool? emailVerified;
  String? image;

  Data({
    this.id,
    this.name,
    this.email,
    this.address,
    this.city,
    this.phone,
    this.emailVerified,
    this.image,
  });

  @override
  String toString() {
    return 'Data(id: $id, name: $name, email: $email, address: $address, city: $city, phone: $phone, emailVerified: $emailVerified, image: $image)';
  }

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! Data) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      email.hashCode ^
      address.hashCode ^
      city.hashCode ^
      phone.hashCode ^
      emailVerified.hashCode ^
      image.hashCode;
}
