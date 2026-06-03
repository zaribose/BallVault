// lib/features/tournament/presentation/bloc/tournament_event.dart

import 'package:equatable/equatable.dart';

/// Base class for all tournament events
abstract class TournamentEvent extends Equatable {
  const TournamentEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load all tournaments
class LoadAllTournamentsEvent extends TournamentEvent {
  const LoadAllTournamentsEvent();
}

/// Event to load club tournaments only
class LoadClubTournamentsEvent extends TournamentEvent {
  const LoadClubTournamentsEvent();
}

/// Event to load international tournaments only
class LoadInternationalTournamentsEvent extends TournamentEvent {
  const LoadInternationalTournamentsEvent();
}

/// Event to search tournaments by query
class SearchTournamentsEvent extends TournamentEvent {
  final String query;

  const SearchTournamentsEvent(this.query);

  @override
  List<Object?> get props => [query];
}

/// Event to get a specific tournament by name
class GetTournamentByNameEvent extends TournamentEvent {
  final String name;

  const GetTournamentByNameEvent(this.name);

  @override
  List<Object?> get props => [name];
}

/// Event to filter tournaments by type
class FilterTournamentsByTypeEvent extends TournamentEvent {
  final String type; // 'club' or 'international'

  const FilterTournamentsByTypeEvent(this.type);

  @override
  List<Object?> get props => [type];
}
