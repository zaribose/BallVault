// lib/features/season/data/repositories/season_repository_impl.dart

import '../../../tournament/domain/entities/season_details.dart';
import '../../domain/entities/match_fixture.dart';
import '../../domain/entities/player_stat.dart';
import '../../domain/repositories/season_repository.dart';
import '../datasources/season_local_datasource.dart';

/// Season repository implementation
///
/// Implements SeasonRepository interface using local data source.
/// This is the Data Layer implementation that bridges domain and data sources.
class SeasonRepositoryImpl implements SeasonRepository {
  final SeasonLocalDataSource _localDataSource;

  const SeasonRepositoryImpl(this._localDataSource);

  @override
  Future<SeasonDetails?> getSeasonDetails({
    required String tournamentName,
    required int year,
  }) async {
    return _localDataSource.getSeasonDetails(
      tournamentName: tournamentName,
      year: year,
    );
  }

  @override
  Future<List<MatchFixture>> getFixtures({
    required String tournamentName,
    required int year,
  }) async {
    return _localDataSource.getFixtures(
      tournamentName: tournamentName,
      year: year,
    );
  }

  @override
  Future<List<MatchFixture>> getFixturesByStage({
    required String tournamentName,
    required int year,
    required String stage,
  }) async {
    final allFixtures = await getFixtures(
      tournamentName: tournamentName,
      year: year,
    );

    return allFixtures.where((fixture) => fixture.stage == stage).toList();
  }

  @override
  Future<MatchFixture?> getFinalMatch({
    required String tournamentName,
    required int year,
  }) async {
    final allFixtures = await getFixtures(
      tournamentName: tournamentName,
      year: year,
    );

    try {
      return allFixtures.firstWhere((fixture) => fixture.isFinal);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<PlayerStat>> getPlayerStats({
    required String tournamentName,
    required int year,
    required String statType,
  }) async {
    return _localDataSource.getPlayerStats(
      tournamentName: tournamentName,
      year: year,
      statType: statType,
    );
  }

  @override
  Future<List<PlayerStat>> getTopScorers({
    required String tournamentName,
    required int year,
  }) async {
    return getPlayerStats(
      tournamentName: tournamentName,
      year: year,
      statType: 'goals',
    );
  }

  @override
  Future<List<PlayerStat>> getTopAssists({
    required String tournamentName,
    required int year,
  }) async {
    return getPlayerStats(
      tournamentName: tournamentName,
      year: year,
      statType: 'assists',
    );
  }

  @override
  Future<List<PlayerStat>> getCleanSheets({
    required String tournamentName,
    required int year,
  }) async {
    return getPlayerStats(
      tournamentName: tournamentName,
      year: year,
      statType: 'cleansheets',
    );
  }

  @override
  Future<List<PlayerStat>> getPlayerOfTheMatch({
    required String tournamentName,
    required int year,
  }) async {
    return getPlayerStats(
      tournamentName: tournamentName,
      year: year,
      statType: 'potm',
    );
  }

  @override
  Future<bool> hasPlayerStats({
    required String tournamentName,
    required int year,
  }) async {
    return _localDataSource.hasPlayerStats(
      tournamentName: tournamentName,
      year: year,
    );
  }

  @override
  Future<bool> hasFixtures({
    required String tournamentName,
    required int year,
  }) async {
    return _localDataSource.hasFixtures(
      tournamentName: tournamentName,
      year: year,
    );
  }
}
