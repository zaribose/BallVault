// lib/features/season/presentation/bloc/season_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_season_details.dart';
import '../../domain/usecases/get_fixtures.dart';
import '../../domain/usecases/get_player_stats.dart';
import 'season_event.dart';
import 'season_state.dart';

/// Bloc for managing season state
///
/// Handles loading season details, fixtures, and player statistics.
class SeasonBloc extends Bloc<SeasonEvent, SeasonState> {
  final GetSeasonDetails getSeasonDetails;
  final GetFixtures getFixtures;
  final GetPlayerStats getPlayerStats;

  SeasonBloc({
    required this.getSeasonDetails,
    required this.getFixtures,
    required this.getPlayerStats,
  }) : super(const SeasonInitial()) {
    // Register event handlers
    on<LoadSeasonDetailsEvent>(_onLoadSeasonDetails);
    on<LoadFixturesEvent>(_onLoadFixtures);
    on<LoadPlayerStatsEvent>(_onLoadPlayerStats);
    on<LoadTopScorersEvent>(_onLoadTopScorers);
    on<LoadTopAssistsEvent>(_onLoadTopAssists);
    on<LoadCleanSheetsEvent>(_onLoadCleanSheets);
    on<LoadCompleteSeasonEvent>(_onLoadCompleteSeason);
  }

  /// Handle loading season details
  Future<void> _onLoadSeasonDetails(
    LoadSeasonDetailsEvent event,
    Emitter<SeasonState> emit,
  ) async {
    emit(const SeasonLoading());

    try {
      final seasonDetails = await getSeasonDetails(
        tournamentName: event.tournamentName,
        year: event.year,
      );

      if (seasonDetails == null) {
        emit(SeasonEmpty(
          'No season data found for ${event.tournamentName} ${event.year}',
        ));
      } else {
        emit(SeasonDetailsLoaded(
          seasonDetails: seasonDetails,
          tournamentName: event.tournamentName,
          year: event.year,
        ));
      }
    } catch (e) {
      emit(SeasonError(
        message: 'Failed to load season details: ${e.toString()}',
        errorCode: 'LOAD_SEASON_ERROR',
      ));
    }
  }

  /// Handle loading fixtures
  Future<void> _onLoadFixtures(
    LoadFixturesEvent event,
    Emitter<SeasonState> emit,
  ) async {
    emit(const SeasonLoading());

    try {
      final fixtures = await getFixtures(
        tournamentName: event.tournamentName,
        year: event.year,
      );

      emit(FixturesLoaded(
        fixtures: fixtures,
        tournamentName: event.tournamentName,
        year: event.year,
      ));
    } catch (e) {
      emit(SeasonError(
        message: 'Failed to load fixtures: ${e.toString()}',
        errorCode: 'LOAD_FIXTURES_ERROR',
      ));
    }
  }

  /// Handle loading player stats by type
  Future<void> _onLoadPlayerStats(
    LoadPlayerStatsEvent event,
    Emitter<SeasonState> emit,
  ) async {
    emit(const SeasonLoading());

    try {
      final stats = await getPlayerStats(
        tournamentName: event.tournamentName,
        year: event.year,
        statType: event.statType,
      );

      emit(PlayerStatsLoaded(
        stats: stats,
        statType: event.statType,
        tournamentName: event.tournamentName,
        year: event.year,
      ));
    } catch (e) {
      emit(SeasonError(
        message: 'Failed to load player stats: ${e.toString()}',
        errorCode: 'LOAD_STATS_ERROR',
      ));
    }
  }

  /// Handle loading top scorers
  Future<void> _onLoadTopScorers(
    LoadTopScorersEvent event,
    Emitter<SeasonState> emit,
  ) async {
    add(LoadPlayerStatsEvent(
      tournamentName: event.tournamentName,
      year: event.year,
      statType: 'goals',
    ));
  }

  /// Handle loading top assists
  Future<void> _onLoadTopAssists(
    LoadTopAssistsEvent event,
    Emitter<SeasonState> emit,
  ) async {
    add(LoadPlayerStatsEvent(
      tournamentName: event.tournamentName,
      year: event.year,
      statType: 'assists',
    ));
  }

  /// Handle loading clean sheets
  Future<void> _onLoadCleanSheets(
    LoadCleanSheetsEvent event,
    Emitter<SeasonState> emit,
  ) async {
    add(LoadPlayerStatsEvent(
      tournamentName: event.tournamentName,
      year: event.year,
      statType: 'cleansheets',
    ));
  }

  /// Handle loading complete season data
  Future<void> _onLoadCompleteSeason(
    LoadCompleteSeasonEvent event,
    Emitter<SeasonState> emit,
  ) async {
    emit(const SeasonLoading());

    try {
      // Load all data sequentially for type safety
      final seasonDetails = await getSeasonDetails(
        tournamentName: event.tournamentName,
        year: event.year,
      );

      final fixtures = await getFixtures(
        tournamentName: event.tournamentName,
        year: event.year,
      );

      final topScorers = await getPlayerStats(
        tournamentName: event.tournamentName,
        year: event.year,
        statType: 'goals',
      );

      final topAssists = await getPlayerStats(
        tournamentName: event.tournamentName,
        year: event.year,
        statType: 'assists',
      );

      if (seasonDetails == null) {
        emit(SeasonEmpty(
          'No season data found for ${event.tournamentName} ${event.year}',
        ));
      } else {
        emit(CompleteSeasonLoaded(
          seasonDetails: seasonDetails,
          fixtures: fixtures,
          topScorers: topScorers,
          topAssists: topAssists,
          tournamentName: event.tournamentName,
          year: event.year,
        ));
      }
    } catch (e) {
      emit(SeasonError(
        message: 'Failed to load complete season data: ${e.toString()}',
        errorCode: 'LOAD_COMPLETE_SEASON_ERROR',
      ));
    }
  }
}
