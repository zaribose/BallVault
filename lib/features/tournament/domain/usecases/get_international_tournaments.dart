// lib/features/tournament/domain/usecases/get_international_tournaments.dart

import '../entities/tournament.dart';
import '../repositories/tournament_repository.dart';

/// Use case: Get international tournaments
///
/// Retrieves only international tournaments (World Cup, Euros, etc.).
///
/// Usage:
/// ```dart
/// final internationalTournaments = await getInternationalTournaments();
/// ```
class GetInternationalTournaments {
  final TournamentRepository repository;

  GetInternationalTournaments(this.repository);

  /// Execute the use case
  Future<List<Tournament>> call() async {
    return await repository.getInternationalTournaments();
  }
}
