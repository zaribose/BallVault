// lib/features/tournament/domain/usecases/get_club_tournaments.dart

import '../entities/tournament.dart';
import '../repositories/tournament_repository.dart';

/// Use case: Get club tournaments
///
/// Retrieves only club tournaments (Premier League, La Liga, etc.).
///
/// Usage:
/// ```dart
/// final clubTournaments = await getClubTournaments();
/// ```
class GetClubTournaments {
  final TournamentRepository repository;

  GetClubTournaments(this.repository);

  /// Execute the use case
  Future<List<Tournament>> call() async {
    return await repository.getClubTournaments();
  }
}
