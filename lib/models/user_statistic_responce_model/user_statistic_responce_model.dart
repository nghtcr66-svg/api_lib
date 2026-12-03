import 'package:collection/collection.dart';

import 'day.dart';
import 'wins_by_category.dart';

class UserStatisticResponceModel {
  String? weekStart;
  String? weekEnd;
  String? timezone;
  int? earnedPoints;
  WinsByCategory? winsByCategory;
  int? playedGames;
  num? winRate;
  List<Day>? days;

  UserStatisticResponceModel({
    this.weekStart,
    this.weekEnd,
    this.timezone,
    this.earnedPoints,
    this.winsByCategory,
    this.playedGames,
    this.winRate,
    this.days,
  });

  @override
  String toString() {
    return 'UserStatisticResponceModel(weekStart: $weekStart, weekEnd: $weekEnd, timezone: $timezone, earnedPoints: $earnedPoints, winsByCategory: $winsByCategory, playedGames: $playedGames, winRate: $winRate, days: $days)';
  }

  factory UserStatisticResponceModel.fromJson(Map<String, dynamic> json) {
    return UserStatisticResponceModel(
      weekStart: json['week_start'] as String?,
      weekEnd: json['week_end'] as String?,
      timezone: json['timezone'] as String?,
      earnedPoints: json['earned_points'] as int?,
      winsByCategory: json['wins_by_category'] == null
          ? null
          : WinsByCategory.fromJson(
              json['wins_by_category'] as Map<String, dynamic>,
            ),
      playedGames: json['played_games'] as int?,
      winRate: json['win_rate'] as num?,
      days: (json['days'] as List<dynamic>?)
          ?.map((e) => Day.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'week_start': weekStart,
    'week_end': weekEnd,
    'timezone': timezone,
    'earned_points': earnedPoints,
    'wins_by_category': winsByCategory?.toJson(),
    'played_games': playedGames,
    'win_rate': winRate,
    'days': days?.map((e) => e.toJson()).toList(),
  };

  UserStatisticResponceModel copyWith({
    String? weekStart,
    String? weekEnd,
    String? timezone,
    int? earnedPoints,
    WinsByCategory? winsByCategory,
    int? playedGames,
    int? winRate,
    List<Day>? days,
  }) {
    return UserStatisticResponceModel(
      weekStart: weekStart ?? this.weekStart,
      weekEnd: weekEnd ?? this.weekEnd,
      timezone: timezone ?? this.timezone,
      earnedPoints: earnedPoints ?? this.earnedPoints,
      winsByCategory: winsByCategory ?? this.winsByCategory,
      playedGames: playedGames ?? this.playedGames,
      winRate: winRate ?? this.winRate,
      days: days ?? this.days,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! UserStatisticResponceModel) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      weekStart.hashCode ^
      weekEnd.hashCode ^
      timezone.hashCode ^
      earnedPoints.hashCode ^
      winsByCategory.hashCode ^
      playedGames.hashCode ^
      winRate.hashCode ^
      days.hashCode;
}
