// lib/features/tournament/domain/usecases/get_tournament_by_name.dart

import '../entities/tournament.dart';
import '../repositories/tournament_repository.dart';

/// Use case: Get tournament by name
///
/// Retrieves a specific tournament by its exact name.
/// Returns null if tournament is not found.
///
/// Usage:
/// ```dart
/// final tournament = await getTournamentByName('Premier League');
/// ```
class GetTournamentByName {
  final TournamentRepository repository;

  GetTournamentByName(this.repository);

  /// Execute the use case
  ///
  /// [name] - Tournament name (case-sensitive)
  /// Returns tournament if found, null otherwise
  Future<Tournament?> call(String name) async {
    if (name.isEmpty) {
      throw ArgumentError('Tournament name cannot be empty');
    }

    return await repository.getTournamentByName(name);
  }
}
