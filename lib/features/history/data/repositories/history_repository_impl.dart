// lib/features/history/data/repositories/history_repository_impl.dart

import '../../domain/entities/timeline_event.dart';
import '../../domain/repositories/history_repository.dart';
import '../datasources/history_local_datasource.dart';

/// History repository implementation
///
/// Implements HistoryRepository interface using local data source.
/// This is the Data Layer implementation that bridges domain and data sources.
class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryLocalDataSource _localDataSource;

  const HistoryRepositoryImpl(this._localDataSource);

  @override
  Future<List<TimelineEvent>> getTournamentHistory(
      String tournamentName) async {
    return _localDataSource.getTournamentHistory(tournamentName);
  }

  @override
  Future<String?> getHistoryAboutText(String tournamentName) async {
    return _localDataSource.getHistoryAboutText(tournamentName);
  }

  @override
  Future<List<TimelineEvent>> getHistoryByYearRange({
    required String tournamentName,
    required int startYear,
    required int endYear,
  }) async {
    return _localDataSource.getHistoryByYearRange(
      tournamentName: tournamentName,
      startYear: startYear,
      endYear: endYear,
    );
  }

  @override
  Future<TimelineEvent?> getLatestHistoryEvent(String tournamentName) async {
    return _localDataSource.getLatestHistoryEvent(tournamentName);
  }

  @override
  Future<TimelineEvent?> getEarliestHistoryEvent(String tournamentName) async {
    return _localDataSource.getEarliestHistoryEvent(tournamentName);
  }

  @override
  Future<bool> hasHistory(String tournamentName) async {
    return _localDataSource.hasHistory(tournamentName);
  }
}
