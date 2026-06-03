// lib/features/season/domain/repositories/season_repository.dart

import '../../../tournament/domain/entities/season_details.dart';
import '../entities/match_fixture.dart';
import '../entities/player_stat.dart';

/// Season repository interface
///
/// Defines the contract for accessing season data (fixtures, stats, etc.).
/// Implementations will be in the data layer.
///
/// This is an abstract interface - NO implementation here.
abstract class SeasonRepository {
  /// Get season details for a specific tournament and year
  Future<SeasonDetails?> getSeasonDetails({
    required String tournamentName,
    required int year,
  });

  /// Get all fixtures for a season
  Future<List<MatchFixture>> getFixtures({
    required String tournamentName,
    required int year,
  });

  /// Get fixtures by stage (e.g., "Group Stage", "Knockout Stage")
  Future<List<MatchFixture>> getFixturesByStage({
    required String tournamentName,
    required int year,
    required String stage,
  });

  /// Get final match for a season
  Future<MatchFixture?> getFinalMatch({
    required String tournamentName,
    required int year,
  });

  /// Get player stats by type
  Future<List<PlayerStat>> getPlayerStats({
    required String tournamentName,
    required int year,
    required String statType, // 'goals', 'assists', 'cleansheets', 'potm'
  });

  /// Get top scorers for a season
  Future<List<PlayerStat>> getTopScorers({
    required String tournamentName,
    required int year,
  });

  /// Get top assists for a season
  Future<List<PlayerStat>> getTopAssists({
    required String tournamentName,
    required int year,
  });

  /// Get clean sheets leaders for a season
  Future<List<PlayerStat>> getCleanSheets({
    required String tournamentName,
    required int year,
  });

  /// Get player of the match awards for a season
  Future<List<PlayerStat>> getPlayerOfTheMatch({
    required String tournamentName,
    required int year,
  });

  /// Check if season has player stats
  Future<bool> hasPlayerStats({
    required String tournamentName,
    required int year,
  });

  /// Check if season has fixtures
  Future<bool> hasFixtures({
    required String tournamentName,
    required int year,
  });
}
