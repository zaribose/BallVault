// lib/features/tournament/data/datasources/tournament_local_datasource.dart

import '../models/tournament_model.dart';
import '../../../../shared/data/tournament_data.dart';

/// Tournament local data source
///
/// Provides tournament data from local/hardcoded sources.
/// In a real app, this might read from local database or cache.
class TournamentLocalDataSource {
  /// Get all tournaments
  List<TournamentModel> getAllTournaments() {
    return TournamentData.getAllTournaments();
  }

  /// Get tournament by name
  TournamentModel? getTournamentByName(String name) {
    try {
      return getAllTournaments().firstWhere(
        (tournament) => tournament.name == name,
      );
    } catch (e) {
      return null;
    }
  }

  /// Get club tournaments
  List<TournamentModel> getClubTournaments() {
    return getAllTournaments()
        .where((tournament) => tournament.type == 'club')
        .toList();
  }

  /// Get international tournaments
  List<TournamentModel> getInternationalTournaments() {
    return getAllTournaments()
        .where((tournament) => tournament.type == 'international')
        .toList();
  }

  /// Search tournaments by query
  List<TournamentModel> searchTournaments(String query) {
    final lowerQuery = query.toLowerCase();
    return getAllTournaments()
        .where(
            (tournament) => tournament.name.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Filter tournaments by type
  List<TournamentModel> filterTournamentsByType(String type) {
    return getAllTournaments()
        .where((tournament) => tournament.type == type)
        .toList();
  }

  /// Get tournament count
  int getTournamentCount() {
    return getAllTournaments().length;
  }

  /// Check if tournament exists
  bool tournamentExists(String name) {
    return getAllTournaments().any((tournament) => tournament.name == name);
  }
}
