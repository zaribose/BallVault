// lib/features/history/data/datasources/history_local_datasource.dart

import '../models/timeline_event_model.dart';
import '../../../../shared/data/history_data.dart';

/// History local data source
///
/// Provides tournament history data from local sources.
class HistoryLocalDataSource {
  /// Get tournament history timeline
  List<TimelineEventModel> getTournamentHistory(String tournamentName) {
    return HistoryData.getTournamentHistory(tournamentName);
  }

  /// Get history about text/description
  String? getHistoryAboutText(String tournamentName) {
    return HistoryData.getHistoryAboutText(tournamentName);
  }

  /// Get history events for a specific year range
  List<TimelineEventModel> getHistoryByYearRange({
    required String tournamentName,
    required int startYear,
    required int endYear,
  }) {
    final allHistory = getTournamentHistory(tournamentName);
    return allHistory
        .where((event) => event.year >= startYear && event.year <= endYear)
        .toList();
  }

  /// Get most recent history event
  TimelineEventModel? getLatestHistoryEvent(String tournamentName) {
    final history = getTournamentHistory(tournamentName);
    if (history.isEmpty) return null;

    return history.reduce((a, b) => a.year > b.year ? a : b);
  }

  /// Get earliest history event
  TimelineEventModel? getEarliestHistoryEvent(String tournamentName) {
    final history = getTournamentHistory(tournamentName);
    if (history.isEmpty) return null;

    return history.reduce((a, b) => a.year < b.year ? a : b);
  }

  /// Check if tournament has history
  bool hasHistory(String tournamentName) {
    return getTournamentHistory(tournamentName).isNotEmpty;
  }
}
