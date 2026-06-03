// lib/features/tournament/domain/usecases/get_all_tournaments.dart

import '../entities/tournament.dart';
import '../repositories/tournament_repository.dart';

/// Use case: Get all tournaments
///
/// Retrieves all available tournaments (both club and international).
///
/// Usage:
/// ```dart
/// final tournaments = await getAllTournaments();
/// ```
class GetAllTournaments {
  final TournamentRepository repository;

  GetAllTournaments(this.repository);

  /// Execute the use case
  Future<List<Tournament>> call() async {
    return await repository.getAllTournaments();
  }
}
