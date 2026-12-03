import 'package:collection/collection.dart';

class RegisterRequestModel {
  String? email;
  String? fullName;
  String? password;
  String? phone;
  String? username;

  RegisterRequestModel({
    this.email,
    this.fullName,
    this.password,
    this.phone,
    this.username,
  });

  @override
  String toString() {
    return 'RegisterRequestModel(email: $email, fullName: $fullName, password: $password, phone: $phone, username: $username)';
  }

  factory RegisterRequestModel.fromJson(Map<String, dynamic> json) {
    return RegisterRequestModel(
      email: json['email'] as String?,
      fullName: json['full_name'] as String?,
      password: json['password'] as String?,
      phone: json['phone'] as String?,
      username: json['username'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'email': email,
    'full_name': fullName,
    'password': password,
    'phone': phone,
    'username': username,
  };

  RegisterRequestModel copyWith({
    String? email,
    String? fullName,
    String? password,
    String? phone,
    String? username,
  }) {
    return RegisterRequestModel(
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      username: username ?? this.username,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! RegisterRequestModel) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      email.hashCode ^
      fullName.hashCode ^
      password.hashCode ^
      phone.hashCode ^
      username.hashCode;
}
