import 'package:collection/collection.dart';

class SubmitGameRequestModel {
  String? action;

  SubmitGameRequestModel({this.action});

  @override
  String toString() => 'SubmitGameRequestModel(action: $action)';

  factory SubmitGameRequestModel.fromJson(Map<String, dynamic> json) {
    return SubmitGameRequestModel(action: json['action'] as String?);
  }

  Map<String, dynamic> toJson() => {'action': action};

  SubmitGameRequestModel copyWith({String? action}) {
    return SubmitGameRequestModel(action: action ?? this.action);
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! SubmitGameRequestModel) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode => action.hashCode;
}
