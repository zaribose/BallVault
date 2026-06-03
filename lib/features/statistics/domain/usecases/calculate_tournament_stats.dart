// lib/features/statistics/domain/usecases/calculate_tournament_stats.dart

import '../entities/tournament_stat.dart';
import '../repositories/statistics_repository.dart';

/// Use case: Calculate tournament stats
///
/// Calculates and retrieves all statistics for a tournament.
///
/// Usage:
/// ```dart
/// final stats = await calculateTournamentStats('Premier League');
/// ```
class CalculateTournamentStats {
  final StatisticsRepository repository;

  CalculateTournamentStats(this.repository);

  /// Execute the use case
  ///
  /// [tournamentName] - Tournament name
  /// Returns list of calculated statistics
  Future<List<TournamentStat>> call(String tournamentName) async {
    if (tournamentName.isEmpty) {
      throw ArgumentError('Tournament name cannot be empty');
    }

    return await repository.calculateTournamentStats(tournamentName);
  }
}
