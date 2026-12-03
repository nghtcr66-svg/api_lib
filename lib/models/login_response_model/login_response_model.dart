import 'package:collection/collection.dart';

import 'profile.dart';

class LoginResponseModel {
  String? accessToken;
  String? tokenType;
  DateTime? expiresAt;
  Profile? profile;

  LoginResponseModel({
    this.accessToken,
    this.tokenType,
    this.expiresAt,
    this.profile,
  });

  @override
  String toString() {
    return 'LoginResponseModel(accessToken: $accessToken, tokenType: $tokenType, expiresAt: $expiresAt, profile: $profile)';
  }

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      accessToken: json['access_token'] as String?,
      tokenType: json['token_type'] as String?,
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
      profile: json['profile'] == null
          ? null
          : Profile.fromJson(json['profile'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'access_token': accessToken,
    'token_type': tokenType,
    'expires_at': expiresAt?.toIso8601String(),
    'profile': profile?.toJson(),
  };

  LoginResponseModel copyWith({
    String? accessToken,
    String? tokenType,
    DateTime? expiresAt,
    Profile? profile,
  }) {
    return LoginResponseModel(
      accessToken: accessToken ?? this.accessToken,
      tokenType: tokenType ?? this.tokenType,
      expiresAt: expiresAt ?? this.expiresAt,
      profile: profile ?? this.profile,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! LoginResponseModel) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      accessToken.hashCode ^
      tokenType.hashCode ^
      expiresAt.hashCode ^
      profile.hashCode;
}
