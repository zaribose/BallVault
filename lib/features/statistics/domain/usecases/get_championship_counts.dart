// lib/features/statistics/domain/usecases/get_championship_counts.dart

import '../repositories/statistics_repository.dart';

/// Use case: Get championship counts
///
/// Retrieves the number of championships won by each team/country.
///
/// Usage:
/// ```dart
/// final counts = await getChampionshipCounts('Champions League');
/// // Returns: { 'Real Madrid': 15, 'AC Milan': 7, ... }
/// ```
class GetChampionshipCounts {
  final StatisticsRepository repository;

  GetChampionshipCounts(this.repository);

  /// Execute the use case
  ///
  /// [tournamentName] - Tournament name
  /// Returns map of team/country -> championship count
  Future<Map<String, int>> call(String tournamentName) async {
    if (tournamentName.isEmpty) {
      throw ArgumentError('Tournament name cannot be empty');
    }

    final counts = await repository.getChampionshipCounts(tournamentName);

    // Sort by count descending
    final sortedEntries = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Map.fromEntries(sortedEntries);
  }
}
