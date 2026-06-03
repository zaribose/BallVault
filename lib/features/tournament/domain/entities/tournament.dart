// lib/features/tournament/domain/entities/tournament.dart

import 'package:equatable/equatable.dart';
import 'season_details.dart';

/// Tournament entity - pure business object
///
/// Represents a football tournament (club or international) with all its seasons.
/// This is a domain entity - NO JSON serialization, NO Flutter dependencies.
class Tournament extends Equatable {
  /// Tournament name (e.g., "Premier League", "Champions League")
  final String name;

  /// Tournament type: 'club' or 'international'
  final String type;

  /// Local asset path for tournament logo
  final String logoPath;

  /// Local asset path for tournament trophy
  final String trophyPath;

  /// List of years/seasons available
  final List<int> years;

  /// List of champion team/country logo paths
  final List<String> champions;

  /// Map of year -> season details
  final Map<int, SeasonDetails> seasonDetails;

  const Tournament({
    required this.name,
    required this.type,
    required this.logoPath,
    required this.trophyPath,
    required this.years,
    required this.champions,
    required this.seasonDetails,
  });

  /// Check if tournament is a club tournament
  bool get isClubTournament => type == 'club';

  /// Check if tournament is an international tournament
  bool get isInternationalTournament => type == 'international';

  /// Get number of seasons
  int get totalSeasons => years.length;

  /// Get latest season year
  int? get latestYear =>
      years.isNotEmpty ? years.reduce((a, b) => a > b ? a : b) : null;

  /// Get earliest season year
  int? get earliestYear =>
      years.isNotEmpty ? years.reduce((a, b) => a < b ? a : b) : null;

  /// Get season details for a specific year
  SeasonDetails? getSeasonByYear(int year) => seasonDetails[year];

  /// Check if season exists for a year
  bool hasSeasonForYear(int year) => seasonDetails.containsKey(year);

  @override
  List<Object?> get props => [
        name,
        type,
        logoPath,
        trophyPath,
        years,
        champions,
        seasonDetails,
      ];

  @override
  bool get stringify => true;
}
