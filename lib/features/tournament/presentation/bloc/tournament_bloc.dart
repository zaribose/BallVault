// lib/features/tournament/presentation/bloc/tournament_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_all_tournaments.dart';
import '../../domain/usecases/get_club_tournaments.dart';
import '../../domain/usecases/get_international_tournaments.dart';
import '../../domain/usecases/get_tournament_by_name.dart';
import '../../domain/usecases/search_tournaments.dart';
import 'tournament_event.dart';
import 'tournament_state.dart';

/// Bloc for managing tournament state
///
/// Handles loading, filtering, and searching tournaments.
class TournamentBloc extends Bloc<TournamentEvent, TournamentState> {
  final GetAllTournaments getAllTournaments;
  final GetClubTournaments getClubTournaments;
  final GetInternationalTournaments getInternationalTournaments;
  final GetTournamentByName getTournamentByName;
  final SearchTournaments searchTournaments;

  TournamentBloc({
    required this.getAllTournaments,
    required this.getClubTournaments,
    required this.getInternationalTournaments,
    required this.getTournamentByName,
    required this.searchTournaments,
  }) : super(const TournamentInitial()) {
    // Register event handlers
    on<LoadAllTournamentsEvent>(_onLoadAllTournaments);
    on<LoadClubTournamentsEvent>(_onLoadClubTournaments);
    on<LoadInternationalTournamentsEvent>(_onLoadInternationalTournaments);
    on<SearchTournamentsEvent>(_onSearchTournaments);
    on<GetTournamentByNameEvent>(_onGetTournamentByName);
    on<FilterTournamentsByTypeEvent>(_onFilterTournamentsByType);
  }

  /// Handle loading all tournaments
  Future<void> _onLoadAllTournaments(
    LoadAllTournamentsEvent event,
    Emitter<TournamentState> emit,
  ) async {
    emit(const TournamentLoading());

    try {
      final tournaments = await getAllTournaments();

      if (tournaments.isEmpty) {
        emit(const TournamentEmpty('No tournaments available'));
      } else {
        emit(TournamentLoaded(
          tournaments: tournaments,
          filterType: 'all',
        ));
      }
    } catch (e) {
      emit(TournamentError(
        message: 'Failed to load tournaments: ${e.toString()}',
        errorCode: 'LOAD_ALL_ERROR',
      ));
    }
  }

  /// Handle loading club tournaments
  Future<void> _onLoadClubTournaments(
    LoadClubTournamentsEvent event,
    Emitter<TournamentState> emit,
  ) async {
    emit(const TournamentLoading());

    try {
      final tournaments = await getClubTournaments();

      if (tournaments.isEmpty) {
        emit(const TournamentEmpty('No club tournaments available'));
      } else {
        emit(TournamentLoaded(
          tournaments: tournaments,
          filterType: 'club',
        ));
      }
    } catch (e) {
      emit(TournamentError(
        message: 'Failed to load club tournaments: ${e.toString()}',
        errorCode: 'LOAD_CLUB_ERROR',
      ));
    }
  }

  /// Handle loading international tournaments
  Future<void> _onLoadInternationalTournaments(
    LoadInternationalTournamentsEvent event,
    Emitter<TournamentState> emit,
  ) async {
    emit(const TournamentLoading());

    try {
      final tournaments = await getInternationalTournaments();

      if (tournaments.isEmpty) {
        emit(const TournamentEmpty('No international tournaments available'));
      } else {
        emit(TournamentLoaded(
          tournaments: tournaments,
          filterType: 'international',
        ));
      }
    } catch (e) {
      emit(TournamentError(
        message: 'Failed to load international tournaments: ${e.toString()}',
        errorCode: 'LOAD_INTERNATIONAL_ERROR',
      ));
    }
  }

  /// Handle searching tournaments
  Future<void> _onSearchTournaments(
    SearchTournamentsEvent event,
    Emitter<TournamentState> emit,
  ) async {
    // Don't show loading for search to keep UI responsive
    if (event.query.isEmpty) {
      // If search is cleared, load all tournaments
      add(const LoadAllTournamentsEvent());
      return;
    }

    emit(const TournamentLoading());

    try {
      final tournaments = await searchTournaments(event.query);

      if (tournaments.isEmpty) {
        emit(TournamentEmpty('No tournaments found for "${event.query}"'));
      } else {
        emit(TournamentLoaded(
          tournaments: tournaments,
          filterType: 'search:${event.query}',
        ));
      }
    } catch (e) {
      emit(TournamentError(
        message: 'Search failed: ${e.toString()}',
        errorCode: 'SEARCH_ERROR',
      ));
    }
  }

  /// Handle getting a specific tournament by name
  Future<void> _onGetTournamentByName(
    GetTournamentByNameEvent event,
    Emitter<TournamentState> emit,
  ) async {
    emit(const TournamentLoading());

    try {
      final tournament = await getTournamentByName(event.name);

      if (tournament == null) {
        emit(TournamentEmpty('Tournament "${event.name}" not found'));
      } else {
        emit(SingleTournamentLoaded(tournament));
      }
    } catch (e) {
      emit(TournamentError(
        message: 'Failed to get tournament: ${e.toString()}',
        errorCode: 'GET_TOURNAMENT_ERROR',
      ));
    }
  }

  /// Handle filtering tournaments by type
  Future<void> _onFilterTournamentsByType(
    FilterTournamentsByTypeEvent event,
    Emitter<TournamentState> emit,
  ) async {
    final type = event.type.toLowerCase();

    if (type == 'club') {
      add(const LoadClubTournamentsEvent());
    } else if (type == 'international') {
      add(const LoadInternationalTournamentsEvent());
    } else {
      add(const LoadAllTournamentsEvent());
    }
  }
}
