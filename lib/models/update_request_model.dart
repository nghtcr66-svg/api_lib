import 'package:collection/collection.dart';

class UpdateRequestModel {
  String? fullName;

  UpdateRequestModel({this.fullName});

  @override
  String toString() => 'UpdateRequestModel(fullName: $fullName)';

  factory UpdateRequestModel.fromJson(Map<String, dynamic> json) {
    return UpdateRequestModel(fullName: json['full_name'] as String?);
  }

  Map<String, dynamic> toJson() => {'full_name': fullName};

  UpdateRequestModel copyWith({String? fullName}) {
    return UpdateRequestModel(fullName: fullName ?? this.fullName);
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! UpdateRequestModel) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode => fullName.hashCode;
}
