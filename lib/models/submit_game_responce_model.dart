import 'package:collection/collection.dart';

class SubmitGameResponceModel {
  int? winnerId;
  String? reason;
  DateTime? finishedAt;
  int? durationMs;
  int? points;

  SubmitGameResponceModel({
    this.winnerId,
    this.reason,
    this.finishedAt,
    this.durationMs,
    this.points,
  });

  @override
  String toString() {
    return 'SubmitGameResponceModel(winnerId: $winnerId, reason: $reason, finishedAt: $finishedAt, durationMs: $durationMs, points: $points)';
  }

  factory SubmitGameResponceModel.fromJson(Map<String, dynamic> json) {
    return SubmitGameResponceModel(
      winnerId: json['winner_id'] as int?,
      reason: json['reason'] as String?,
      finishedAt: json['finished_at'] == null
          ? null
          : DateTime.parse(json['finished_at'] as String),
      durationMs: json['duration_ms'] as int?,
      points: json['points'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
    'winner_id': winnerId,
    'reason': reason,
    'finished_at': finishedAt?.toIso8601String(),
    'duration_ms': durationMs,
    'points': points,
  };

  SubmitGameResponceModel copyWith({
    int? winnerId,
    String? reason,
    DateTime? finishedAt,
    int? durationMs,
    int? points,
  }) {
    return SubmitGameResponceModel(
      winnerId: winnerId ?? this.winnerId,
      reason: reason ?? this.reason,
      finishedAt: finishedAt ?? this.finishedAt,
      durationMs: durationMs ?? this.durationMs,
      points: points ?? this.points,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! SubmitGameResponceModel) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      winnerId.hashCode ^
      reason.hashCode ^
      finishedAt.hashCode ^
      durationMs.hashCode ^
      points.hashCode;
}
