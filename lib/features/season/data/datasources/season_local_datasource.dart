// lib/features/season/data/datasources/season_local_datasource.dart

import '../../../tournament/domain/entities/season_details.dart';
import '../models/match_fixture_model.dart';
import '../models/player_stat_model.dart';
import '../../../tournament/data/datasources/tournament_local_datasource.dart';

/// Season local data source
///
/// Provides season data (fixtures, player stats) from local sources.
class SeasonLocalDataSource {
  final TournamentLocalDataSource tournamentDataSource;

  SeasonLocalDataSource(this.tournamentDataSource);

  /// Get season details for a specific tournament and year
  SeasonDetails? getSeasonDetails({
    required String tournamentName,
    required int year,
  }) {
    final tournament = tournamentDataSource.getTournamentByName(tournamentName);
    if (tournament == null) return null;

    return tournament.seasonDetails[year];
  }

  /// Get fixtures for a season
  List<MatchFixtureModel> getFixtures({
    required String tournamentName,
    required int year,
  }) {
    final seasonDetails = getSeasonDetails(
      tournamentName: tournamentName,
      year: year,
    );

    if (seasonDetails == null || seasonDetails.fixtures == null) {
      return [];
    }

    // Parse fixtures
    final fixturesData = seasonDetails.fixtures;
    if (fixturesData is List) {
      return fixturesData
          .map((item) => MatchFixtureModel.fromMap(item as Map))
          .toList();
    }

    return [];
  }

  /// Get player stats by type
  List<PlayerStatModel> getPlayerStats({
    required String tournamentName,
    required int year,
    required String statType,
  }) {
    final seasonDetails = getSeasonDetails(
      tournamentName: tournamentName,
      year: year,
    );

    if (seasonDetails == null) return [];

    List<Map<String, dynamic>>? statsData;

    switch (statType.toLowerCase()) {
      case 'goals':
        statsData = seasonDetails.goalsTopScorer;
        break;
      case 'assists':
        statsData = seasonDetails.assistsTopScorer;
        break;
      case 'cleansheets':
        statsData = seasonDetails.cleanSheets;
        break;
      case 'potm':
        statsData = seasonDetails.playerOfTheMatch;
        break;
    }

    if (statsData == null || statsData.isEmpty) return [];

    return PlayerStatModel.fromMapList(statsData, statType);
  }

  /// Check if season has player stats
  bool hasPlayerStats({
    required String tournamentName,
    required int year,
  }) {
    final seasonDetails = getSeasonDetails(
      tournamentName: tournamentName,
      year: year,
    );

    return seasonDetails?.hasPlayerStats ?? false;
  }

  /// Check if season has fixtures
  bool hasFixtures({
    required String tournamentName,
    required int year,
  }) {
    final seasonDetails = getSeasonDetails(
      tournamentName: tournamentName,
      year: year,
    );

    return seasonDetails?.hasFixtures ?? false;
  }
}
