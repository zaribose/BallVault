// lib/features/history/domain/usecases/get_tournament_history.dart

import '../entities/timeline_event.dart';
import '../repositories/history_repository.dart';

/// Use case: Get tournament history
///
/// Retrieves the complete history timeline for a tournament.
///
/// Usage:
/// ```dart
/// final history = await getTournamentHistory('Champions League');
/// ```
class GetTournamentHistory {
  final HistoryRepository repository;

  GetTournamentHistory(this.repository);

  /// Execute the use case
  ///
  /// [tournamentName] - Tournament name (e.g., "Champions League")
  /// Returns list of timeline events (sorted by year, descending)
  Future<List<TimelineEvent>> call(String tournamentName) async {
    if (tournamentName.isEmpty) {
      throw ArgumentError('Tournament name cannot be empty');
    }

    final history = await repository.getTournamentHistory(tournamentName);

    // Sort by year descending (most recent first)
    history.sort((a, b) => b.year.compareTo(a.year));

    return history;
  }
}
