import 'package:collection/collection.dart';

class WinsByCategory {
  int? additionalProp1;
  int? additionalProp2;
  int? additionalProp3;

  WinsByCategory({
    this.additionalProp1,
    this.additionalProp2,
    this.additionalProp3,
  });

  @override
  String toString() {
    return 'WinsByCategory(additionalProp1: $additionalProp1, additionalProp2: $additionalProp2, additionalProp3: $additionalProp3)';
  }

  factory WinsByCategory.fromJson(Map<String, dynamic> json) {
    return WinsByCategory(
      additionalProp1: json['additionalProp1'] as int?,
      additionalProp2: json['additionalProp2'] as int?,
      additionalProp3: json['additionalProp3'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
    'additionalProp1': additionalProp1,
    'additionalProp2': additionalProp2,
    'additionalProp3': additionalProp3,
  };

  WinsByCategory copyWith({
    int? additionalProp1,
    int? additionalProp2,
    int? additionalProp3,
  }) {
    return WinsByCategory(
      additionalProp1: additionalProp1 ?? this.additionalProp1,
      additionalProp2: additionalProp2 ?? this.additionalProp2,
      additionalProp3: additionalProp3 ?? this.additionalProp3,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! WinsByCategory) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      additionalProp1.hashCode ^
      additionalProp2.hashCode ^
      additionalProp3.hashCode;
}
