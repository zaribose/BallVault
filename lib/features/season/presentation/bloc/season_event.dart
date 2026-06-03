// lib/features/season/presentation/bloc/season_event.dart

import 'package:equatable/equatable.dart';

/// Base class for all season events
abstract class SeasonEvent extends Equatable {
  const SeasonEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load season details
class LoadSeasonDetailsEvent extends SeasonEvent {
  final String tournamentName;
  final int year;

  const LoadSeasonDetailsEvent({
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [tournamentName, year];
}

/// Event to load fixtures for a season
class LoadFixturesEvent extends SeasonEvent {
  final String tournamentName;
  final int year;

  const LoadFixturesEvent({
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [tournamentName, year];
}

/// Event to load player stats by type
class LoadPlayerStatsEvent extends SeasonEvent {
  final String tournamentName;
  final int year;
  final String statType; // 'goals', 'assists', 'cleansheets', 'potm'

  const LoadPlayerStatsEvent({
    required this.tournamentName,
    required this.year,
    required this.statType,
  });

  @override
  List<Object?> get props => [tournamentName, year, statType];
}

/// Event to load top scorers
class LoadTopScorersEvent extends SeasonEvent {
  final String tournamentName;
  final int year;

  const LoadTopScorersEvent({
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [tournamentName, year];
}

/// Event to load top assists
class LoadTopAssistsEvent extends SeasonEvent {
  final String tournamentName;
  final int year;

  const LoadTopAssistsEvent({
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [tournamentName, year];
}

/// Event to load clean sheets
class LoadCleanSheetsEvent extends SeasonEvent {
  final String tournamentName;
  final int year;

  const LoadCleanSheetsEvent({
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [tournamentName, year];
}

/// Event to load complete season data (details + fixtures + stats)
class LoadCompleteSeasonEvent extends SeasonEvent {
  final String tournamentName;
  final int year;

  const LoadCompleteSeasonEvent({
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [tournamentName, year];
}
