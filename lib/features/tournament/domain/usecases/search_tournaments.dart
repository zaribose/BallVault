// lib/features/tournament/domain/usecases/search_tournaments.dart

import '../entities/tournament.dart';
import '../repositories/tournament_repository.dart';

/// Use case: Search tournaments
///
/// Searches tournaments by query string (matches tournament name).
/// Returns empty list if no matches found.
///
/// Usage:
/// ```dart
/// final results = await searchTournaments('League');
/// // Returns: Premier League, Champions League, Europa League, Conference League
/// ```
class SearchTournaments {
  final TournamentRepository repository;

  SearchTournaments(this.repository);

  /// Execute the use case
  ///
  /// [query] - Search query string
  /// Returns list of matching tournaments (case-insensitive)
  Future<List<Tournament>> call(String query) async {
    if (query.isEmpty) {
      // Return all tournaments if query is empty
      return await repository.getAllTournaments();
    }

    return await repository.searchTournaments(query);
  }
}
