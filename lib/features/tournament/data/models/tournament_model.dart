// lib/features/tournament/data/models/tournament_model.dart

import '../../domain/entities/tournament.dart';
import 'season_details_model.dart';

/// TournamentModel - Data model extending Tournament entity
///
/// Adds JSON serialization/deserialization to the domain entity.
/// Used by data sources and repository implementations.
class TournamentModel extends Tournament {
  const TournamentModel({
    required super.name,
    required super.type,
    required super.logoPath,
    required super.trophyPath,
    required super.years,
    required super.champions,
    required super.seasonDetails,
  });

  /// Create TournamentModel from domain entity
  factory TournamentModel.fromEntity(Tournament tournament) {
    return TournamentModel(
      name: tournament.name,
      type: tournament.type,
      logoPath: tournament.logoPath,
      trophyPath: tournament.trophyPath,
      years: tournament.years,
      champions: tournament.champions,
      seasonDetails: tournament.seasonDetails,
    );
  }

  /// Create TournamentModel from JSON
  factory TournamentModel.fromJson(Map<String, dynamic> json) {
    // Parse season details map
    final Map<int, SeasonDetailsModel> parsedSeasonDetails = {};
    if (json['seasonDetails'] != null) {
      final seasonDetailsJson = json['seasonDetails'] as Map<String, dynamic>;
      seasonDetailsJson.forEach((key, value) {
        final year = int.parse(key);
        parsedSeasonDetails[year] = SeasonDetailsModel.fromJson(value);
      });
    }

    return TournamentModel(
      name: json['name'] as String,
      type: json['type'] as String,
      logoPath: json['logoPath'] as String,
      trophyPath: json['trophyPath'] as String,
      years: (json['years'] as List<dynamic>).map((e) => e as int).toList(),
      champions:
          (json['champions'] as List<dynamic>).map((e) => e as String).toList(),
      seasonDetails: parsedSeasonDetails,
    );
  }

  /// Convert TournamentModel to JSON
  Map<String, dynamic> toJson() {
    // Convert season details map to JSON
    final Map<String, dynamic> seasonDetailsJson = {};
    seasonDetails.forEach((year, details) {
      seasonDetailsJson[year.toString()] =
          SeasonDetailsModel.fromEntity(details).toJson();
    });

    return {
      'name': name,
      'type': type,
      'logoPath': logoPath,
      'trophyPath': trophyPath,
      'years': years,
      'champions': champions,
      'seasonDetails': seasonDetailsJson,
    };
  }

  /// Create TournamentModel with raw data (for hardcoded data sources)
  factory TournamentModel.create({
    required String name,
    required String type,
    required String logoPath,
    required String trophyPath,
    required List<int> years,
    required List<String> champions,
    required Map<int, dynamic> seasonDetailsRaw,
  }) {
    // Convert raw season details to SeasonDetailsModel
    final Map<int, SeasonDetailsModel> parsedSeasonDetails = {};
    seasonDetailsRaw.forEach((year, details) {
      if (details is Map) {
        parsedSeasonDetails[year] = SeasonDetailsModel.fromMap(details);
      }
    });

    return TournamentModel(
      name: name,
      type: type,
      logoPath: logoPath,
      trophyPath: trophyPath,
      years: years,
      champions: champions,
      seasonDetails: parsedSeasonDetails,
    );
  }

  /// Create TournamentModel from legacy Tournament class
  factory TournamentModel.fromLegacy(dynamic legacyTournament) {
    // Convert legacy string years to integers
    final years = (legacyTournament.years as List<dynamic>)
        .map((y) => int.tryParse(y.toString()) ?? 0)
        .toList();

    // Convert legacy champions map (String->String) to List<String>
    final champions = years.map((year) {
      final championPath = legacyTournament.champions[year.toString()];
      return championPath?.toString() ?? '';
    }).toList();

    // Convert legacy season details
    final Map<int, SeasonDetailsModel> parsedSeasonDetails = {};
    final legacySeasonDetails =
        legacyTournament.seasonDetails as Map<String, dynamic>;

    years.forEach((year) {
      final yearStr = year.toString();
      if (legacySeasonDetails.containsKey(yearStr)) {
        final details = legacySeasonDetails[yearStr] as Map<String, dynamic>;
        parsedSeasonDetails[year] = SeasonDetailsModel.fromMap(details);
      }
    });

    return TournamentModel(
      name: legacyTournament.name as String,
      type: legacyTournament.type as String,
      logoPath: legacyTournament.logo as String,
      trophyPath: legacyTournament.trophy as String,
      years: years,
      champions: champions,
      seasonDetails: parsedSeasonDetails,
    );
  }
}
