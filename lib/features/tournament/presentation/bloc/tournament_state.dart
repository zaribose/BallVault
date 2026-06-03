// lib/features/tournament/presentation/bloc/tournament_state.dart

import 'package:equatable/equatable.dart';
import '../../domain/entities/tournament.dart';

/// Base class for all tournament states
abstract class TournamentState extends Equatable {
  const TournamentState();

  @override
  List<Object?> get props => [];
}

/// Initial state before any data is loaded
class TournamentInitial extends TournamentState {
  const TournamentInitial();
}

/// State when tournaments are being loaded
class TournamentLoading extends TournamentState {
  const TournamentLoading();
}

/// State when tournaments are successfully loaded
class TournamentLoaded extends TournamentState {
  final List<Tournament> tournaments;
  final String? filterType; // 'all', 'club', 'international', or search query

  const TournamentLoaded({
    required this.tournaments,
    this.filterType,
  });

  @override
  List<Object?> get props => [tournaments, filterType];

  /// Check if list is empty
  bool get isEmpty => tournaments.isEmpty;

  /// Get count of tournaments
  int get count => tournaments.length;

  /// Create a copy with updated fields
  TournamentLoaded copyWith({
    List<Tournament>? tournaments,
    String? filterType,
  }) {
    return TournamentLoaded(
      tournaments: tournaments ?? this.tournaments,
      filterType: filterType ?? this.filterType,
    );
  }
}

/// State when a single tournament is loaded
class SingleTournamentLoaded extends TournamentState {
  final Tournament tournament;

  const SingleTournamentLoaded(this.tournament);

  @override
  List<Object?> get props => [tournament];
}

/// State when tournament loading fails
class TournamentError extends TournamentState {
  final String message;
  final String? errorCode;

  const TournamentError({
    required this.message,
    this.errorCode,
  });

  @override
  List<Object?> get props => [message, errorCode];
}

/// State when no tournaments are found (e.g., empty search)
class TournamentEmpty extends TournamentState {
  final String message;

  const TournamentEmpty(this.message);

  @override
  List<Object?> get props => [message];
}
