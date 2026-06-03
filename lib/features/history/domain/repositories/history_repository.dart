// lib/features/history/domain/repositories/history_repository.dart

import '../entities/timeline_event.dart';

/// History repository interface
///
/// Defines the contract for accessing tournament history data.
/// Implementations will be in the data layer.
///
/// This is an abstract interface - NO implementation here.
abstract class HistoryRepository {
  /// Get tournament history timeline
  Future<List<TimelineEvent>> getTournamentHistory(String tournamentName);

  /// Get history about text/description
  Future<String?> getHistoryAboutText(String tournamentName);

  /// Get history events for a specific year range
  Future<List<TimelineEvent>> getHistoryByYearRange({
    required String tournamentName,
    required int startYear,
    required int endYear,
  });

  /// Get most recent history event
  Future<TimelineEvent?> getLatestHistoryEvent(String tournamentName);

  /// Get earliest history event
  Future<TimelineEvent?> getEarliestHistoryEvent(String tournamentName);

  /// Check if tournament has history
  Future<bool> hasHistory(String tournamentName);
}
