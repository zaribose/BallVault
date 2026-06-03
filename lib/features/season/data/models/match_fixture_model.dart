// lib/features/season/data/models/match_fixture_model.dart

import '../../domain/entities/match_fixture.dart';

/// MatchFixtureModel - Data model extending MatchFixture entity
///
/// Adds JSON serialization/deserialization to the domain entity.
/// Used by data sources and repository implementations.
class MatchFixtureModel extends MatchFixture {
  const MatchFixtureModel({
    required super.homeTeam,
    required super.awayTeam,
    super.homeTeamLogo,
    super.awayTeamLogo,
    super.homeScore,
    super.awayScore,
    super.date,
    super.stage,
    super.location,
    super.isFinal = false,
  });

  /// Create MatchFixtureModel from domain entity
  factory MatchFixtureModel.fromEntity(MatchFixture fixture) {
    return MatchFixtureModel(
      homeTeam: fixture.homeTeam,
      awayTeam: fixture.awayTeam,
      homeTeamLogo: fixture.homeTeamLogo,
      awayTeamLogo: fixture.awayTeamLogo,
      homeScore: fixture.homeScore,
      awayScore: fixture.awayScore,
      date: fixture.date,
      stage: fixture.stage,
      location: fixture.location,
      isFinal: fixture.isFinal,
    );
  }

  /// Create MatchFixtureModel from JSON
  factory MatchFixtureModel.fromJson(Map<String, dynamic> json) {
    return MatchFixtureModel(
      homeTeam: json['homeTeam'] as String,
      awayTeam: json['awayTeam'] as String,
      homeTeamLogo: json['homeTeamLogo'] as String?,
      awayTeamLogo: json['awayTeamLogo'] as String?,
      homeScore: json['homeScore'] as int?,
      awayScore: json['awayScore'] as int?,
      date: json['date'] as String?,
      stage: json['stage'] as String?,
      location: json['location'] as String?,
      isFinal: json['isFinal'] as bool? ?? false,
    );
  }

  /// Create MatchFixtureModel from raw Map (for hardcoded data)
  factory MatchFixtureModel.fromMap(Map<dynamic, dynamic> map) {
    return MatchFixtureModel(
      homeTeam: map['homeTeam'] as String? ?? '',
      awayTeam: map['awayTeam'] as String? ?? '',
      homeTeamLogo: map['homeTeamLogo'] as String?,
      awayTeamLogo: map['awayTeamLogo'] as String?,
      homeScore: map['homeScore'] as int?,
      awayScore: map['awayScore'] as int?,
      date: map['date'] as String?,
      stage: map['stage'] as String?,
      location: map['location'] as String?,
      isFinal: map['isFinal'] as bool? ?? false,
    );
  }

  /// Convert MatchFixtureModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'homeTeam': homeTeam,
      'awayTeam': awayTeam,
      'homeTeamLogo': homeTeamLogo,
      'awayTeamLogo': awayTeamLogo,
      'homeScore': homeScore,
      'awayScore': awayScore,
      'date': date,
      'stage': stage,
      'location': location,
      'isFinal': isFinal,
    };
  }
}
