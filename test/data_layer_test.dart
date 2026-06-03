// test/data_layer_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:football_app/features/tournament/data/datasources/tournament_local_datasource.dart';
import 'package:football_app/features/season/data/datasources/season_local_datasource.dart';
import 'package:football_app/features/history/data/datasources/history_local_datasource.dart';
import 'package:football_app/features/statistics/data/datasources/statistics_local_datasource.dart';
import 'package:football_app/features/tournament/data/repositories/tournament_repository_impl.dart';
import 'package:football_app/features/season/data/repositories/season_repository_impl.dart';
import 'package:football_app/features/history/data/repositories/history_repository_impl.dart';
import 'package:football_app/features/statistics/data/repositories/statistics_repository_impl.dart';

void main() {
  group('Phase 3 Data Layer Tests', () {
    late TournamentLocalDataSource tournamentDataSource;
    late SeasonLocalDataSource seasonDataSource;
    late HistoryLocalDataSource historyDataSource;
    late StatisticsLocalDataSource statisticsDataSource;

    late TournamentRepositoryImpl tournamentRepository;
    late SeasonRepositoryImpl seasonRepository;
    late HistoryRepositoryImpl historyRepository;
    late StatisticsRepositoryImpl statisticsRepository;

    setUp(() {
      // Initialize data sources
      tournamentDataSource = TournamentLocalDataSource();
      seasonDataSource = SeasonLocalDataSource(tournamentDataSource);
      historyDataSource = HistoryLocalDataSource();
      statisticsDataSource = StatisticsLocalDataSource();

      // Initialize repositories
      tournamentRepository = TournamentRepositoryImpl(tournamentDataSource);
      seasonRepository = SeasonRepositoryImpl(seasonDataSource);
      historyRepository = HistoryRepositoryImpl(historyDataSource);
      statisticsRepository = StatisticsRepositoryImpl(statisticsDataSource);
    });

    group('Tournament Data Source Tests', () {
      test('should get all tournaments', () {
        final tournaments = tournamentDataSource.getAllTournaments();

        expect(tournaments, isNotEmpty);
        expect(tournaments.length, greaterThan(0));
        print('✅ Found ${tournaments.length} tournaments');
      });

      test('should get tournament by name', () {
        final tournament =
            tournamentDataSource.getTournamentByName('Premier League');

        expect(tournament, isNotNull);
        expect(tournament?.name, equals('Premier League'));
        expect(tournament?.type, equals('club'));
        print('✅ Premier League found: ${tournament?.name}');
      });

      test('should filter club tournaments', () {
        final clubTournaments = tournamentDataSource.getClubTournaments();

        expect(clubTournaments, isNotEmpty);
        expect(clubTournaments.every((t) => t.type == 'club'), isTrue);
        print('✅ Found ${clubTournaments.length} club tournaments');
      });

      test('should filter international tournaments', () {
        final intlTournaments =
            tournamentDataSource.getInternationalTournaments();

        expect(intlTournaments, isNotEmpty);
        expect(intlTournaments.every((t) => t.type == 'international'), isTrue);
        print('✅ Found ${intlTournaments.length} international tournaments');
      });

      test('should search tournaments', () {
        final results = tournamentDataSource.searchTournaments('league');

        expect(results, isNotEmpty);
        print('✅ Search "league" found ${results.length} results');
      });

      test('should check tournament exists', () {
        final exists = tournamentDataSource.tournamentExists('Premier League');

        expect(exists, isTrue);
        print('✅ Premier League exists: $exists');
      });

      test('should get tournament count', () {
        final count = tournamentDataSource.getTournamentCount();

        expect(count, greaterThan(0));
        print('✅ Total tournament count: $count');
      });
    });

    group('Season Data Source Tests', () {
      test('should get season details', () {
        final seasonDetails = seasonDataSource.getSeasonDetails(
          tournamentName: 'Premier League',
          year: 2020,
        );

        expect(seasonDetails, isNotNull);
        expect(seasonDetails?.winnerName, equals('Liverpool FC'));
        print('✅ 2020 Premier League winner: ${seasonDetails?.winnerName}');
      });

      test('should get fixtures', () {
        final fixtures = seasonDataSource.getFixtures(
          tournamentName: 'Premier League',
          year: 2020,
        );

        expect(fixtures, isNotEmpty);
        print('✅ Found ${fixtures.length} fixtures for 2020 Premier League');
      });

      test('should check has fixtures', () {
        final hasFixtures = seasonDataSource.hasFixtures(
          tournamentName: 'Premier League',
          year: 2020,
        );

        expect(hasFixtures, isTrue);
        print('✅ 2020 Premier League has fixtures: $hasFixtures');
      });

      test('should get player stats by type', () {
        final goals = seasonDataSource.getPlayerStats(
          tournamentName: 'Premier League',
          year: 2020,
          statType: 'goals',
        );

        print('✅ Found ${goals.length} goal scorers for 2020 Premier League');
      });

      test('should check has player stats', () {
        final hasStats = seasonDataSource.hasPlayerStats(
          tournamentName: 'Premier League',
          year: 2020,
        );

        print('✅ 2020 Premier League has player stats: $hasStats');
      });
    });

    group('History Data Source Tests', () {
      test('should get tournament history', () {
        final history =
            historyDataSource.getTournamentHistory('Premier League');

        expect(history, isNotEmpty);
        print('✅ Found ${history.length} history events for Premier League');
      });

      test('should get history about text', () {
        final aboutText =
            historyDataSource.getHistoryAboutText('Premier League');

        expect(aboutText, isNotNull);
        expect(aboutText, isNotEmpty);
        print(
            '✅ Premier League about text exists: ${aboutText!.substring(0, 50)}...');
      });

      test('should get history by year range', () {
        final history = historyDataSource.getHistoryByYearRange(
          tournamentName: 'Premier League',
          startYear: 2020,
          endYear: 2022,
        );

        expect(history, isNotEmpty);
        print('✅ Found ${history.length} events between 2020-2022');
      });

      test('should get latest history event', () {
        final latestEvent =
            historyDataSource.getLatestHistoryEvent('Premier League');

        expect(latestEvent, isNotNull);
        print('✅ Latest event: ${latestEvent?.year} - ${latestEvent?.title}');
      });

      test('should get earliest history event', () {
        final earliestEvent =
            historyDataSource.getEarliestHistoryEvent('Premier League');

        expect(earliestEvent, isNotNull);
        print(
            '✅ Earliest event: ${earliestEvent?.year} - ${earliestEvent?.title}');
      });

      test('should check has history', () {
        final hasHistory = historyDataSource.hasHistory('Premier League');

        expect(hasHistory, isTrue);
        print('✅ Premier League has history: $hasHistory');
      });
    });

    group('Statistics Data Source Tests', () {
      test('should calculate tournament stats', () {
        final stats =
            statisticsDataSource.calculateTournamentStats('Premier League');

        expect(stats, isNotEmpty);
        expect(stats.containsKey('totalSeasons'), isTrue);
        print('✅ Stats calculated: ${stats.keys.join(", ")}');
      });

      test('should get stats by category', () {
        final overviewStats = statisticsDataSource.getStatsByCategory(
          tournamentName: 'Premier League',
          category: 'overview',
        );

        expect(overviewStats, isNotEmpty);
        print('✅ Found ${overviewStats.length} overview stats');
      });

      test('should get total seasons', () {
        final totalSeasons =
            statisticsDataSource.getTotalSeasons('Premier League');

        expect(totalSeasons, greaterThan(0));
        print('✅ Total seasons: $totalSeasons');
      });

      test('should get total goals', () {
        final totalGoals = statisticsDataSource.getTotalGoals('Premier League');

        expect(totalGoals, greaterThan(0));
        print('✅ Total goals: $totalGoals');
      });

      test('should get total matches', () {
        final totalMatches =
            statisticsDataSource.getTotalMatches('Premier League');

        expect(totalMatches, greaterThan(0));
        print('✅ Total matches: $totalMatches');
      });

      test('should get most successful team', () {
        final mostSuccessful =
            statisticsDataSource.getMostSuccessfulTeam('Premier League');

        expect(mostSuccessful, isNotNull);
        print(
            '✅ Most successful team: ${mostSuccessful?["team"]} (${mostSuccessful?["count"]} titles)');
      });
    });

    group('Tournament Repository Tests', () {
      test('should get all tournaments through repository', () async {
        final tournaments = await tournamentRepository.getAllTournaments();

        expect(tournaments, isNotEmpty);
        print('✅ Repository returned ${tournaments.length} tournaments');
      });

      test('should get tournament by name through repository', () async {
        final tournament =
            await tournamentRepository.getTournamentByName('Premier League');

        expect(tournament, isNotNull);
        expect(tournament?.name, equals('Premier League'));
        print('✅ Repository found tournament: ${tournament?.name}');
      });

      test('should search tournaments through repository', () async {
        final results = await tournamentRepository.searchTournaments('league');

        expect(results, isNotEmpty);
        print('✅ Repository search found ${results.length} results');
      });

      test('should check tournament exists through repository', () async {
        final exists =
            await tournamentRepository.tournamentExists('Premier League');

        expect(exists, isTrue);
        print('✅ Repository confirmed existence: $exists');
      });
    });

    group('Season Repository Tests', () {
      test('should get season details through repository', () async {
        final seasonDetails = await seasonRepository.getSeasonDetails(
          tournamentName: 'Premier League',
          year: 2020,
        );

        expect(seasonDetails, isNotNull);
        expect(seasonDetails?.winnerName, equals('Liverpool FC'));
        print('✅ Repository got season: ${seasonDetails?.winnerName}');
      });

      test('should get fixtures through repository', () async {
        final fixtures = await seasonRepository.getFixtures(
          tournamentName: 'Premier League',
          year: 2020,
        );

        expect(fixtures, isNotEmpty);
        print('✅ Repository got ${fixtures.length} fixtures');
      });

      test('should get final match through repository', () async {
        final finalMatch = await seasonRepository.getFinalMatch(
          tournamentName: 'Premier League',
          year: 2020,
        );

        if (finalMatch != null) {
          print(
              '✅ Repository got final: ${finalMatch.homeTeam} vs ${finalMatch.awayTeam}');
        } else {
          print('⚠️ No final match marked as isFinal=true');
        }
      });

      test('should get top scorers through repository', () async {
        final topScorers = await seasonRepository.getTopScorers(
          tournamentName: 'Premier League',
          year: 2020,
        );

        print('✅ Repository got ${topScorers.length} top scorers');
      });
    });

    group('History Repository Tests', () {
      test('should get tournament history through repository', () async {
        final history =
            await historyRepository.getTournamentHistory('Premier League');

        expect(history, isNotEmpty);
        print('✅ Repository got ${history.length} history events');
      });

      test('should get history about text through repository', () async {
        final aboutText =
            await historyRepository.getHistoryAboutText('Premier League');

        expect(aboutText, isNotNull);
        print('✅ Repository got about text');
      });

      test('should get latest history event through repository', () async {
        final latestEvent =
            await historyRepository.getLatestHistoryEvent('Premier League');

        expect(latestEvent, isNotNull);
        print('✅ Repository got latest event: ${latestEvent?.year}');
      });
    });

    group('Statistics Repository Tests', () {
      test('should calculate stats through repository', () async {
        final stats = await statisticsRepository
            .calculateTournamentStats('Premier League');

        expect(stats, isNotEmpty);
        print('✅ Repository calculated ${stats.length} stats');
      });

      test('should get stats by category through repository', () async {
        final stats = await statisticsRepository.getStatsByCategory(
          tournamentName: 'Premier League',
          category: 'overview',
        );

        expect(stats, isNotEmpty);
        print('✅ Repository got ${stats.length} stats in overview category');
      });

      test('should get total seasons through repository', () async {
        final totalSeasons =
            await statisticsRepository.getTotalSeasons('Premier League');

        expect(totalSeasons, greaterThan(0));
        print('✅ Repository got total seasons: $totalSeasons');
      });

      test('should get most successful team through repository', () async {
        final mostSuccessful =
            await statisticsRepository.getMostSuccessfulTeam('Premier League');

        expect(mostSuccessful, isNotNull);
        print('✅ Repository got most successful team: $mostSuccessful');
      });
    });

    group('Integration Tests', () {
      test('should get complete tournament data flow', () async {
        // Get tournament
        final tournament =
            await tournamentRepository.getTournamentByName('Premier League');
        expect(tournament, isNotNull);

        // Get season for tournament
        final season = await seasonRepository.getSeasonDetails(
          tournamentName: tournament!.name,
          year: 2020,
        );
        expect(season, isNotNull);

        // Get history for tournament
        final history =
            await historyRepository.getTournamentHistory(tournament.name);
        expect(history, isNotEmpty);

        // Get stats for tournament
        final stats = await statisticsRepository
            .calculateTournamentStats(tournament.name);
        expect(stats, isNotEmpty);

        print('✅ Complete data flow working: ${tournament.name}');
        print('   - Season: ${season?.winnerName}');
        print('   - History events: ${history.length}');
        print('   - Stats: ${stats.length}');
      });
    });
  });
}
