// lib/features/tournament/data/repositories/tournament_repository_impl.dart

import '../../domain/entities/tournament.dart';
import '../../domain/repositories/tournament_repository.dart';
import '../datasources/tournament_local_datasource.dart';

/// Tournament repository implementation
///
/// Implements TournamentRepository interface using local data source.
/// This is the Data Layer implementation that bridges domain and data sources.
class TournamentRepositoryImpl implements TournamentRepository {
  final TournamentLocalDataSource _localDataSource;

  const TournamentRepositoryImpl(this._localDataSource);

  @override
  Future<List<Tournament>> getAllTournaments() async {
    return _localDataSource.getAllTournaments();
  }

  @override
  Future<List<Tournament>> getClubTournaments() async {
    return _localDataSource.getClubTournaments();
  }

  @override
  Future<List<Tournament>> getInternationalTournaments() async {
    return _localDataSource.getInternationalTournaments();
  }

  @override
  Future<Tournament?> getTournamentByName(String name) async {
    return _localDataSource.getTournamentByName(name);
  }

  @override
  Future<List<Tournament>> searchTournaments(String query) async {
    return _localDataSource.searchTournaments(query);
  }

  @override
  Future<List<Tournament>> filterTournamentsByType(String type) async {
    return _localDataSource.filterTournamentsByType(type);
  }

  @override
  Future<int> getTournamentCount() async {
    return _localDataSource.getTournamentCount();
  }

  @override
  Future<bool> tournamentExists(String name) async {
    return _localDataSource.tournamentExists(name);
  }
}
