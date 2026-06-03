// lib/features/statistics/data/datasources/statistics_local_datasource.dart

import '../models/tournament_stat_model.dart';
import '../../../../shared/data/statistics_data.dart';

/// Statistics local data source
///
/// Provides pre-calculated tournament statistics from local sources.
class StatisticsLocalDataSource {
  /// Calculate tournament statistics
  ///
  /// Returns a map of statistics with various metrics:
  /// - totalSeasons: Total number of seasons played
  /// - totalMatches: Total matches across all seasons
  /// - totalGoals: Total goals scored
  /// - mostTitles: Team with most championships
  /// - averageGoalsPerMatch: Average goals per match
  Map<String, dynamic> calculateTournamentStats(String tournamentName) {
    return StatisticsData.calculateStats(tournamentName);
  }

  /// Get statistics by category
  ///
  /// Returns formatted TournamentStat objects for display in UI.
  /// Categories: 'overview', 'performance', 'records'
  List<TournamentStatModel> getStatsByCategory({
    required String tournamentName,
    String? category,
  }) {
    final rawStats = calculateTournamentStats(tournamentName);

    // Convert raw stats to TournamentStat objects
    final stats = <TournamentStatModel>[];

    // Overview statistics
    if (category == null || category == 'overview') {
      if (rawStats.containsKey('totalSeasons')) {
        stats.add(TournamentStatModel(
          label: 'Total Seasons',
          value: rawStats['totalSeasons'] as num,
          icon: 'calendar_today',
          unit: 'seasons',
          category: 'overview',
        ));
      }

      if (rawStats.containsKey('totalMatches')) {
        stats.add(TournamentStatModel(
          label: 'Total Matches',
          value: rawStats['totalMatches'] as num,
          icon: 'sports_soccer',
          unit: 'matches',
          category: 'overview',
        ));
      }
    }

    // Performance statistics
    if (category == null || category == 'performance') {
      if (rawStats.containsKey('totalGoals')) {
        stats.add(TournamentStatModel(
          label: 'Total Goals',
          value: rawStats['totalGoals'] as num,
          icon: 'emoji_events',
          unit: 'goals',
          category: 'performance',
        ));
      }

      if (rawStats.containsKey('averageGoalsPerMatch')) {
        stats.add(TournamentStatModel(
          label: 'Avg Goals/Match',
          value: rawStats['averageGoalsPerMatch'] as num,
          icon: 'timeline',
          unit: 'goals',
          category: 'performance',
        ));
      }
    }

    // Records statistics
    if (category == null || category == 'records') {
      if (rawStats.containsKey('mostTitles')) {
        final mostTitles = rawStats['mostTitles'] as Map<String, dynamic>;
        stats.add(TournamentStatModel(
          label: 'Most Titles',
          value: mostTitles['count'] as num,
          icon: 'military_tech',
          unit: mostTitles['team'] as String,
          category: 'records',
        ));
      }
    }

    return stats;
  }

  /// Get total seasons count
  int getTotalSeasons(String tournamentName) {
    final stats = calculateTournamentStats(tournamentName);
    return (stats['totalSeasons'] as num?)?.toInt() ?? 0;
  }

  /// Get total goals scored
  int getTotalGoals(String tournamentName) {
    final stats = calculateTournamentStats(tournamentName);
    return (stats['totalGoals'] as num?)?.toInt() ?? 0;
  }

  /// Get total matches played
  int getTotalMatches(String tournamentName) {
    final stats = calculateTournamentStats(tournamentName);
    return (stats['totalMatches'] as num?)?.toInt() ?? 0;
  }

  /// Get most successful team
  Map<String, dynamic>? getMostSuccessfulTeam(String tournamentName) {
    final stats = calculateTournamentStats(tournamentName);
    return stats['mostTitles'] as Map<String, dynamic>?;
  }

  /// Get championship counts for all teams
  ///
  /// Returns a map of team names to their championship counts.
  Map<String, int> getChampionshipCounts(String tournamentName) {
    // This would need more detailed data from the data source
    // For now, return based on mostTitles if available
    final mostSuccessful = getMostSuccessfulTeam(tournamentName);

    if (mostSuccessful != null) {
      return {
        mostSuccessful['team'] as String:
            (mostSuccessful['count'] as num).toInt(),
      };
    }

    return {};
  }
}
