// test/bloc_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:football_app/core/di/injection_container.dart';
import 'package:football_app/features/tournament/presentation/bloc/tournament_bloc.dart';
import 'package:football_app/features/tournament/presentation/bloc/tournament_event.dart';
import 'package:football_app/features/tournament/presentation/bloc/tournament_state.dart';
import 'package:football_app/features/season/presentation/bloc/season_bloc.dart';
import 'package:football_app/features/season/presentation/bloc/season_event.dart';
import 'package:football_app/features/season/presentation/bloc/season_state.dart';

void main() {
  setUpAll(() async {
    await initializeDependencies();
  });

  tearDownAll(() async {
    await resetDependencies();
  });

  group('Tournament Bloc Tests', () {
    late TournamentBloc bloc;

    setUp(() {
      bloc = sl<TournamentBloc>();
    });

    tearDown(() {
      bloc.close();
    });

    test('initial state should be TournamentInitial', () {
      expect(bloc.state, isA<TournamentInitial>());
    });

    test(
        'should emit [TournamentLoading, TournamentLoaded] when loading all tournaments',
        () async {
      // Arrange
      final expectedStates = [
        isA<TournamentLoading>(),
        isA<TournamentLoaded>(),
      ];

      // Act
      bloc.add(const LoadAllTournamentsEvent());

      // Assert
      await expectLater(
        bloc.stream,
        emitsInOrder(expectedStates),
      );
    });

    test('should load tournaments successfully', () async {
      // Act
      bloc.add(const LoadAllTournamentsEvent());

      await Future.delayed(const Duration(milliseconds: 100));

      // Assert
      expect(bloc.state, isA<TournamentLoaded>());
      final state = bloc.state as TournamentLoaded;
      expect(state.tournaments.isNotEmpty, isTrue);
      expect(state.filterType, equals('all'));
      print('✅ Loaded ${state.count} tournaments');
    });

    test('should filter club tournaments', () async {
      // Act
      bloc.add(const LoadClubTournamentsEvent());

      await Future.delayed(const Duration(milliseconds: 100));

      // Assert
      expect(bloc.state, isA<TournamentLoaded>());
      final state = bloc.state as TournamentLoaded;
      expect(state.tournaments.every((t) => t.type == 'club'), isTrue);
      expect(state.filterType, equals('club'));
      print('✅ Loaded ${state.count} club tournaments');
    });

    test('should filter international tournaments', () async {
      // Act
      bloc.add(const LoadInternationalTournamentsEvent());

      await Future.delayed(const Duration(milliseconds: 100));

      // Assert
      expect(bloc.state, isA<TournamentLoaded>());
      final state = bloc.state as TournamentLoaded;
      expect(state.tournaments.every((t) => t.type == 'international'), isTrue);
      expect(state.filterType, equals('international'));
      print('✅ Loaded ${state.count} international tournaments');
    });

    test('should search tournaments', () async {
      // Act
      bloc.add(const SearchTournamentsEvent('league'));

      await Future.delayed(const Duration(milliseconds: 100));

      // Assert
      expect(bloc.state, isA<TournamentLoaded>());
      final state = bloc.state as TournamentLoaded;
      expect(state.tournaments.isNotEmpty, isTrue);
      print('✅ Search found ${state.count} tournaments');
    });

    test('should get specific tournament by name', () async {
      // Act
      bloc.add(const GetTournamentByNameEvent('Premier League'));

      await Future.delayed(const Duration(milliseconds: 100));

      // Assert
      expect(bloc.state, isA<SingleTournamentLoaded>());
      final state = bloc.state as SingleTournamentLoaded;
      expect(state.tournament.name, equals('Premier League'));
      print('✅ Found tournament: ${state.tournament.name}');
    });
  });

  group('Season Bloc Tests', () {
    late SeasonBloc bloc;

    setUp(() {
      bloc = sl<SeasonBloc>();
    });

    tearDown(() {
      bloc.close();
    });

    test('initial state should be SeasonInitial', () {
      expect(bloc.state, isA<SeasonInitial>());
    });

    test('should emit [SeasonLoading, SeasonDetailsLoaded] when loading season',
        () async {
      // Arrange
      final expectedStates = [
        isA<SeasonLoading>(),
        isA<SeasonDetailsLoaded>(),
      ];

      // Act
      bloc.add(const LoadSeasonDetailsEvent(
        tournamentName: 'Premier League',
        year: 2020,
      ));

      // Assert
      await expectLater(
        bloc.stream,
        emitsInOrder(expectedStates),
      );
    });

    test('should load season details successfully', () async {
      // Act
      bloc.add(const LoadSeasonDetailsEvent(
        tournamentName: 'Premier League',
        year: 2020,
      ));

      await Future.delayed(const Duration(milliseconds: 100));

      // Assert
      expect(bloc.state, isA<SeasonDetailsLoaded>());
      final state = bloc.state as SeasonDetailsLoaded;
      expect(state.seasonDetails.winnerName, equals('Liverpool FC'));
      expect(state.tournamentName, equals('Premier League'));
      expect(state.year, equals(2020));
      print('✅ Loaded season: ${state.seasonDetails.winnerName}');
    });

    test('should load fixtures', () async {
      // Act
      bloc.add(const LoadFixturesEvent(
        tournamentName: 'Premier League',
        year: 2020,
      ));

      await Future.delayed(const Duration(milliseconds: 100));

      // Assert
      expect(bloc.state, isA<FixturesLoaded>());
      final state = bloc.state as FixturesLoaded;
      print('✅ Loaded ${state.count} fixtures');
    });

    test('should load player stats', () async {
      // Act
      bloc.add(const LoadPlayerStatsEvent(
        tournamentName: 'Premier League',
        year: 2020,
        statType: 'goals',
      ));

      await Future.delayed(const Duration(milliseconds: 100));

      // Assert
      expect(bloc.state, isA<PlayerStatsLoaded>());
      final state = bloc.state as PlayerStatsLoaded;
      expect(state.statType, equals('goals'));
      print('✅ Loaded ${state.count} player stats');
    });

    test('should load complete season data', () async {
      // Act
      bloc.add(const LoadCompleteSeasonEvent(
        tournamentName: 'Premier League',
        year: 2020,
      ));

      await Future.delayed(const Duration(milliseconds: 200));

      // Assert
      expect(bloc.state, isA<CompleteSeasonLoaded>());
      final state = bloc.state as CompleteSeasonLoaded;
      expect(state.seasonDetails.winnerName, equals('Liverpool FC'));
      print('✅ Loaded complete season data');
      print('   - Winner: ${state.seasonDetails.winnerName}');
      print('   - Fixtures: ${state.fixtures.length}');
      print('   - Top Scorers: ${state.topScorers.length}');
      print('   - Top Assists: ${state.topAssists.length}');
    });
  });
}
