// lib/features/statistics/data/repositories/statistics_repository_impl.dart

import '../../domain/entities/tournament_stat.dart';
import '../../domain/repositories/statistics_repository.dart';
import '../datasources/statistics_local_datasource.dart';

/// Statistics repository implementation
///
/// Implements StatisticsRepository interface using local data source.
/// This is the Data Layer implementation that bridges domain and data sources.
class StatisticsRepositoryImpl implements StatisticsRepository {
  final StatisticsLocalDataSource _localDataSource;

  const StatisticsRepositoryImpl(this._localDataSource);

  @override
  Future<List<TournamentStat>> calculateTournamentStats(
      String tournamentName) async {
    // Get all stats without category filter
    return _localDataSource.getStatsByCategory(
      tournamentName: tournamentName,
    );
  }

  @override
  Future<List<TournamentStat>> getStatsByCategory({
    required String tournamentName,
    required String category,
  }) async {
    return _localDataSource.getStatsByCategory(
      tournamentName: tournamentName,
      category: category,
    );
  }

  @override
  Future<int> getTotalSeasons(String tournamentName) async {
    return _localDataSource.getTotalSeasons(tournamentName);
  }

  @override
  Future<int> getTotalGoals(String tournamentName) async {
    return _localDataSource.getTotalGoals(tournamentName);
  }

  @override
  Future<int> getTotalMatches(String tournamentName) async {
    return _localDataSource.getTotalMatches(tournamentName);
  }

  @override
  Future<String?> getMostSuccessfulTeam(String tournamentName) async {
    final result = _localDataSource.getMostSuccessfulTeam(tournamentName);
    return result?['team'] as String?;
  }

  @override
  Future<Map<String, int>> getChampionshipCounts(String tournamentName) async {
    return _localDataSource.getChampionshipCounts(tournamentName);
  }
}
