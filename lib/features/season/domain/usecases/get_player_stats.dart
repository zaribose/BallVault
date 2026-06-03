// lib/features/season/domain/usecases/get_player_stats.dart

import '../entities/player_stat.dart';
import '../repositories/season_repository.dart';

/// Use case: Get player stats
///
/// Retrieves player statistics for a specific season and stat type.
///
/// Usage:
/// ```dart
/// final topScorers = await getPlayerStats(
///   tournamentName: 'Premier League',
///   year: 2020,
///   statType: 'goals',
/// );
/// ```
class GetPlayerStats {
  final SeasonRepository repository;

  GetPlayerStats(this.repository);

  /// Execute the use case
  ///
  /// [tournamentName] - Tournament name
  /// [year] - Season year
  /// [statType] - Type of stat: 'goals', 'assists', 'cleansheets', 'potm'
  /// Returns list of player stats (empty if none available)
  Future<List<PlayerStat>> call({
    required String tournamentName,
    required int year,
    required String statType,
  }) async {
    if (tournamentName.isEmpty) {
      throw ArgumentError('Tournament name cannot be empty');
    }

    if (year < 1900 || year > 2100) {
      throw ArgumentError('Invalid year: $year');
    }

    final validStatTypes = ['goals', 'assists', 'cleansheets', 'potm'];
    if (!validStatTypes.contains(statType.toLowerCase())) {
      throw ArgumentError(
        'Invalid stat type: $statType. Must be one of: ${validStatTypes.join(", ")}',
      );
    }

    return await repository.getPlayerStats(
      tournamentName: tournamentName,
      year: year,
      statType: statType,
    );
  }
}
