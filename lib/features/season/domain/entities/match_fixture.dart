// lib/features/season/domain/entities/match_fixture.dart

import 'package:equatable/equatable.dart';

/// MatchFixture entity - represents a single match/fixture
///
/// This is a domain entity - NO JSON serialization, NO Flutter dependencies.
class MatchFixture extends Equatable {
  /// Home team name
  final String homeTeam;

  /// Away team name
  final String awayTeam;

  /// Home team logo path
  final String? homeTeamLogo;

  /// Away team logo path
  final String? awayTeamLogo;

  /// Home team score
  final int? homeScore;

  /// Away team score
  final int? awayScore;

  /// Match date
  final String? date;

  /// Match stage (e.g., "Final", "Semi-Final", "Group Stage")
  final String? stage;

  /// Match location/stadium
  final String? location;

  /// Is this a final match?
  final bool isFinal;

  const MatchFixture({
    required this.homeTeam,
    required this.awayTeam,
    this.homeTeamLogo,
    this.awayTeamLogo,
    this.homeScore,
    this.awayScore,
    this.date,
    this.stage,
    this.location,
    this.isFinal = false,
  });

  /// Check if match has been played (scores available)
  bool get isPlayed => homeScore != null && awayScore != null;

  /// Check if match is upcoming (no scores)
  bool get isUpcoming => !isPlayed;

  /// Get winner team name (null if draw or not played)
  String? get winner {
    if (!isPlayed) return null;
    if (homeScore! > awayScore!) return homeTeam;
    if (awayScore! > homeScore!) return awayTeam;
    return null; // Draw
  }

  /// Check if match is a draw
  bool get isDraw => isPlayed && homeScore == awayScore;

  /// Get score display (e.g., "3 - 1" or "- vs -")
  String get scoreDisplay {
    if (isPlayed) {
      return '$homeScore - $awayScore';
    }
    return '- vs -';
  }

  /// Get full match display (e.g., "Liverpool 3 - 1 Chelsea")
  String get fullDisplay {
    return '$homeTeam $scoreDisplay $awayTeam';
  }

  @override
  List<Object?> get props => [
        homeTeam,
        awayTeam,
        homeTeamLogo,
        awayTeamLogo,
        homeScore,
        awayScore,
        date,
        stage,
        location,
        isFinal,
      ];

  @override
  bool get stringify => true;
}
