// lib/features/statistics/domain/repositories/statistics_repository.dart

import '../entities/tournament_stat.dart';

/// Statistics repository interface
///
/// Defines the contract for calculating and accessing tournament statistics.
/// Implementations will be in the data layer.
///
/// This is an abstract interface - NO implementation here.
abstract class StatisticsRepository {
  /// Calculate all statistics for a tournament
  Future<List<TournamentStat>> calculateTournamentStats(String tournamentName);

  /// Get statistics by category
  Future<List<TournamentStat>> getStatsByCategory({
    required String tournamentName,
    required String category,
  });

  /// Get total seasons count
  Future<int> getTotalSeasons(String tournamentName);

  /// Get total goals scored across all seasons
  Future<int> getTotalGoals(String tournamentName);

  /// Get total matches played
  Future<int> getTotalMatches(String tournamentName);

  /// Get most successful team/country
  Future<String?> getMostSuccessfulTeam(String tournamentName);

  /// Get championship count by team
  Future<Map<String, int>> getChampionshipCounts(String tournamentName);
}
