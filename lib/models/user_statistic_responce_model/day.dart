import 'package:collection/collection.dart';

class Day {
  String? date;
  int? earnedPoints;
  int? scheduledGames;

  Day({this.date, this.earnedPoints, this.scheduledGames});

  @override
  String toString() {
    return 'Day(date: $date, earnedPoints: $earnedPoints, scheduledGames: $scheduledGames)';
  }

  factory Day.fromJson(Map<String, dynamic> json) => Day(
    date: json['date'] as String?,
    earnedPoints: json['earned_points'] as int?,
    scheduledGames: json['scheduled_games'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'date': date,
    'earned_points': earnedPoints,
    'scheduled_games': scheduledGames,
  };

  Day copyWith({String? date, int? earnedPoints, int? scheduledGames}) {
    return Day(
      date: date ?? this.date,
      earnedPoints: earnedPoints ?? this.earnedPoints,
      scheduledGames: scheduledGames ?? this.scheduledGames,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! Day) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      date.hashCode ^ earnedPoints.hashCode ^ scheduledGames.hashCode;
}
