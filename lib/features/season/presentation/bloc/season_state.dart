// lib/features/season/presentation/bloc/season_state.dart

import 'package:equatable/equatable.dart';
import '../../../tournament/domain/entities/season_details.dart';
import '../../domain/entities/match_fixture.dart';
import '../../domain/entities/player_stat.dart';

/// Base class for all season states
abstract class SeasonState extends Equatable {
  const SeasonState();

  @override
  List<Object?> get props => [];
}

/// Initial state before any data is loaded
class SeasonInitial extends SeasonState {
  const SeasonInitial();
}

/// State when season data is being loaded
class SeasonLoading extends SeasonState {
  const SeasonLoading();
}

/// State when season details are successfully loaded
class SeasonDetailsLoaded extends SeasonState {
  final SeasonDetails seasonDetails;
  final String tournamentName;
  final int year;

  const SeasonDetailsLoaded({
    required this.seasonDetails,
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [seasonDetails, tournamentName, year];
}

/// State when fixtures are successfully loaded
class FixturesLoaded extends SeasonState {
  final List<MatchFixture> fixtures;
  final String tournamentName;
  final int year;

  const FixturesLoaded({
    required this.fixtures,
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [fixtures, tournamentName, year];

  bool get isEmpty => fixtures.isEmpty;
  int get count => fixtures.length;
}

/// State when player stats are successfully loaded
class PlayerStatsLoaded extends SeasonState {
  final List<PlayerStat> stats;
  final String statType;
  final String tournamentName;
  final int year;

  const PlayerStatsLoaded({
    required this.stats,
    required this.statType,
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [stats, statType, tournamentName, year];

  bool get isEmpty => stats.isEmpty;
  int get count => stats.length;
}

/// State when complete season data is loaded (details + fixtures + stats)
class CompleteSeasonLoaded extends SeasonState {
  final SeasonDetails seasonDetails;
  final List<MatchFixture> fixtures;
  final List<PlayerStat> topScorers;
  final List<PlayerStat> topAssists;
  final String tournamentName;
  final int year;

  const CompleteSeasonLoaded({
    required this.seasonDetails,
    required this.fixtures,
    required this.topScorers,
    required this.topAssists,
    required this.tournamentName,
    required this.year,
  });

  @override
  List<Object?> get props => [
        seasonDetails,
        fixtures,
        topScorers,
        topAssists,
        tournamentName,
        year,
      ];

  bool get hasFixtures => fixtures.isNotEmpty;
  bool get hasStats => topScorers.isNotEmpty || topAssists.isNotEmpty;
}

/// State when season loading fails
class SeasonError extends SeasonState {
  final String message;
  final String? errorCode;

  const SeasonError({
    required this.message,
    this.errorCode,
  });

  @override
  List<Object?> get props => [message, errorCode];
}

/// State when no season data is found
class SeasonEmpty extends SeasonState {
  final String message;

  const SeasonEmpty(this.message);

  @override
  List<Object?> get props => [message];
}
