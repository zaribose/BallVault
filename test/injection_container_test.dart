// test/injection_container_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:football_app/core/di/injection_container.dart';

// Data Sources
import 'package:football_app/features/tournament/data/datasources/tournament_local_datasource.dart';
import 'package:football_app/features/season/data/datasources/season_local_datasource.dart';
import 'package:football_app/features/history/data/datasources/history_local_datasource.dart';
import 'package:football_app/features/statistics/data/datasources/statistics_local_datasource.dart';

// Repository Interfaces
import 'package:football_app/features/tournament/domain/repositories/tournament_repository.dart';
import 'package:football_app/features/season/domain/repositories/season_repository.dart';
import 'package:football_app/features/history/domain/repositories/history_repository.dart';
import 'package:football_app/features/statistics/domain/repositories/statistics_repository.dart';

// Use Cases
import 'package:football_app/features/tournament/domain/usecases/get_all_tournaments.dart';
import 'package:football_app/features/tournament/domain/usecases/get_club_tournaments.dart';
import 'package:football_app/features/season/domain/usecases/get_season_details.dart';
import 'package:football_app/features/history/domain/usecases/get_tournament_history.dart';
import 'package:football_app/features/statistics/domain/usecases/calculate_tournament_stats.dart';

void main() {
  setUpAll(() async {
    // Initialize dependencies before running tests
    await initializeDependencies();
  });

  tearDownAll(() async {
    // Clean up after all tests
    await resetDependencies();
  });

  group('Dependency Injection Container Tests', () {
    test('should be initialized', () {
      expect(isDependenciesInitialized, isTrue);
    });

    group('Data Sources Registration', () {
      test('should resolve TournamentLocalDataSource', () {
        final dataSource = sl<TournamentLocalDataSource>();

        expect(dataSource, isNotNull);
        expect(dataSource, isA<TournamentLocalDataSource>());
        print('✅ TournamentLocalDataSource resolved');
      });

      test('should resolve SeasonLocalDataSource', () {
        final dataSource = sl<SeasonLocalDataSource>();

        expect(dataSource, isNotNull);
        expect(dataSource, isA<SeasonLocalDataSource>());
        print('✅ SeasonLocalDataSource resolved');
      });

      test('should resolve HistoryLocalDataSource', () {
        final dataSource = sl<HistoryLocalDataSource>();

        expect(dataSource, isNotNull);
        expect(dataSource, isA<HistoryLocalDataSource>());
        print('✅ HistoryLocalDataSource resolved');
      });

      test('should resolve StatisticsLocalDataSource', () {
        final dataSource = sl<StatisticsLocalDataSource>();

        expect(dataSource, isNotNull);
        expect(dataSource, isA<StatisticsLocalDataSource>());
        print('✅ StatisticsLocalDataSource resolved');
      });

      test('should return same instance for singletons', () {
        final dataSource1 = sl<TournamentLocalDataSource>();
        final dataSource2 = sl<TournamentLocalDataSource>();

        expect(identical(dataSource1, dataSource2), isTrue);
        print('✅ Data sources are singletons');
      });
    });

    group('Repositories Registration', () {
      test('should resolve TournamentRepository', () {
        final repository = sl<TournamentRepository>();

        expect(repository, isNotNull);
        expect(repository, isA<TournamentRepository>());
        print('✅ TournamentRepository resolved');
      });

      test('should resolve SeasonRepository', () {
        final repository = sl<SeasonRepository>();

        expect(repository, isNotNull);
        expect(repository, isA<SeasonRepository>());
        print('✅ SeasonRepository resolved');
      });

      test('should resolve HistoryRepository', () {
        final repository = sl<HistoryRepository>();

        expect(repository, isNotNull);
        expect(repository, isA<HistoryRepository>());
        print('✅ HistoryRepository resolved');
      });

      test('should resolve StatisticsRepository', () {
        final repository = sl<StatisticsRepository>();

        expect(repository, isNotNull);
        expect(repository, isA<StatisticsRepository>());
        print('✅ StatisticsRepository resolved');
      });

      test('should return same instance for repository singletons', () {
        final repository1 = sl<TournamentRepository>();
        final repository2 = sl<TournamentRepository>();

        expect(identical(repository1, repository2), isTrue);
        print('✅ Repositories are singletons');
      });
    });

    group('Use Cases Registration', () {
      test('should resolve GetAllTournaments', () {
        final useCase = sl<GetAllTournaments>();

        expect(useCase, isNotNull);
        expect(useCase, isA<GetAllTournaments>());
        print('✅ GetAllTournaments resolved');
      });

      test('should resolve GetClubTournaments', () {
        final useCase = sl<GetClubTournaments>();

        expect(useCase, isNotNull);
        expect(useCase, isA<GetClubTournaments>());
        print('✅ GetClubTournaments resolved');
      });

      test('should resolve GetSeasonDetails', () {
        final useCase = sl<GetSeasonDetails>();

        expect(useCase, isNotNull);
        expect(useCase, isA<GetSeasonDetails>());
        print('✅ GetSeasonDetails resolved');
      });

      test('should resolve GetTournamentHistory', () {
        final useCase = sl<GetTournamentHistory>();

        expect(useCase, isNotNull);
        expect(useCase, isA<GetTournamentHistory>());
        print('✅ GetTournamentHistory resolved');
      });

      test('should resolve CalculateTournamentStats', () {
        final useCase = sl<CalculateTournamentStats>();

        expect(useCase, isNotNull);
        expect(useCase, isA<CalculateTournamentStats>());
        print('✅ CalculateTournamentStats resolved');
      });

      test('should return different instances for factory use cases', () {
        final useCase1 = sl<GetAllTournaments>();
        final useCase2 = sl<GetAllTournaments>();

        expect(identical(useCase1, useCase2), isFalse);
        print('✅ Use cases are factories (new instance each time)');
      });
    });

    group('Dependency Chain Tests', () {
      test('should have proper dependency chain for tournament feature',
          () async {
        final useCase = sl<GetAllTournaments>();
        final tournaments = await useCase();

        expect(tournaments, isNotEmpty);
        print(
            '✅ Tournament dependency chain working: ${tournaments.length} tournaments');
      });

      test('should have proper dependency chain for season feature', () async {
        final useCase = sl<GetSeasonDetails>();
        final season = await useCase(
          tournamentName: 'Premier League',
          year: 2020,
        );

        expect(season, isNotNull);
        expect(season?.winnerName, equals('Liverpool FC'));
        print('✅ Season dependency chain working: ${season?.winnerName}');
      });

      test('should have proper dependency chain for history feature', () async {
        final useCase = sl<GetTournamentHistory>();
        final history = await useCase('Premier League');

        expect(history, isNotEmpty);
        print('✅ History dependency chain working: ${history.length} events');
      });

      test('should have proper dependency chain for statistics feature',
          () async {
        final useCase = sl<CalculateTournamentStats>();
        final stats = await useCase('Premier League');

        expect(stats, isNotEmpty);
        print('✅ Statistics dependency chain working: ${stats.length} stats');
      });
    });

    group('Integration Tests', () {
      test('should work with multiple features simultaneously', () async {
        // Get all tournaments
        final getAllTournaments = sl<GetAllTournaments>();
        final tournaments = await getAllTournaments();
        expect(tournaments, isNotEmpty);

        // Get season details
        final getSeasonDetails = sl<GetSeasonDetails>();
        final season = await getSeasonDetails(
          tournamentName: 'Premier League',
          year: 2020,
        );
        expect(season, isNotNull);

        // Get history
        final getTournamentHistory = sl<GetTournamentHistory>();
        final history = await getTournamentHistory('Premier League');
        expect(history, isNotEmpty);

        // Calculate stats
        final calculateStats = sl<CalculateTournamentStats>();
        final stats = await calculateStats('Premier League');
        expect(stats, isNotEmpty);

        print('✅ All features working simultaneously');
        print('   - Tournaments: ${tournaments.length}');
        print('   - Season: ${season?.winnerName}');
        print('   - History: ${history.length} events');
        print('   - Stats: ${stats.length} metrics');
      });
    });

    group('Reset and Reinitialize Tests', () {
      test('should be able to reset and reinitialize', () async {
        // Verify initialized
        expect(isDependenciesInitialized, isTrue);

        // Reset
        await resetDependencies();
        expect(isDependenciesInitialized, isFalse);

        // Reinitialize
        await initializeDependencies();
        expect(isDependenciesInitialized, isTrue);

        // Verify still works
        final useCase = sl<GetAllTournaments>();
        final tournaments = await useCase();
        expect(tournaments, isNotEmpty);

        print('✅ Reset and reinitialize working');
      });
    });
  });
}
