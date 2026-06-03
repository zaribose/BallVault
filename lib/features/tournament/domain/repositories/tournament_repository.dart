// lib/features/tournament/domain/repositories/tournament_repository.dart

import '../entities/tournament.dart';

/// Tournament repository interface
///
/// Defines the contract for accessing tournament data.
/// Implementations will be in the data layer.
///
/// This is an abstract interface - NO implementation here.
abstract class TournamentRepository {
  /// Get all tournaments (both club and international)
  Future<List<Tournament>> getAllTournaments();

  /// Get only club tournaments
  Future<List<Tournament>> getClubTournaments();

  /// Get only international tournaments
  Future<List<Tournament>> getInternationalTournaments();

  /// Get a specific tournament by name
  Future<Tournament?> getTournamentByName(String name);

  /// Search tournaments by query string
  Future<List<Tournament>> searchTournaments(String query);

  /// Filter tournaments by type
  Future<List<Tournament>> filterTournamentsByType(String type);

  /// Get tournament count
  Future<int> getTournamentCount();

  /// Check if tournament exists
  Future<bool> tournamentExists(String name);
}
