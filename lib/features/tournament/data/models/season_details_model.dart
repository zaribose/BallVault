// lib/features/tournament/data/models/season_details_model.dart

import '../../domain/entities/season_details.dart';

/// SeasonDetailsModel - Data model extending SeasonDetails entity
///
/// Adds JSON serialization/deserialization to the domain entity.
/// Used by data sources and repository implementations.
class SeasonDetailsModel extends SeasonDetails {
  const SeasonDetailsModel({
    required super.winnerName,
    super.winnerLogo,
    super.ball,
    super.ballName,
    super.stadiumName,
    super.stadium,
    super.host,
    super.celebrationImage,
    super.remoteCelebrationUrl,
    super.remoteBallUrl,
    super.remoteStadiumUrl,
    super.goalsTopScorer,
    super.assistsTopScorer,
    super.cleanSheets,
    super.playerOfTheMatch,
    super.fixtures,
  });

  /// Create SeasonDetailsModel from domain entity
  factory SeasonDetailsModel.fromEntity(SeasonDetails details) {
    return SeasonDetailsModel(
      winnerName: details.winnerName,
      winnerLogo: details.winnerLogo,
      ball: details.ball,
      ballName: details.ballName,
      stadiumName: details.stadiumName,
      stadium: details.stadium,
      host: details.host,
      celebrationImage: details.celebrationImage,
      remoteCelebrationUrl: details.remoteCelebrationUrl,
      remoteBallUrl: details.remoteBallUrl,
      remoteStadiumUrl: details.remoteStadiumUrl,
      goalsTopScorer: details.goalsTopScorer,
      assistsTopScorer: details.assistsTopScorer,
      cleanSheets: details.cleanSheets,
      playerOfTheMatch: details.playerOfTheMatch,
      fixtures: details.fixtures,
    );
  }

  /// Create SeasonDetailsModel from JSON
  factory SeasonDetailsModel.fromJson(Map<String, dynamic> json) {
    return SeasonDetailsModel(
      winnerName: json['winnerName'] as String,
      winnerLogo: json['winnerLogo'] as String?,
      ball: json['ball'] as String?,
      ballName: json['ballName'] as String?,
      stadiumName: json['stadiumName'] as String?,
      stadium: json['stadium'] as String?,
      host: json['host'] as String?,
      celebrationImage: json['celebrationImage'] as String?,
      remoteCelebrationUrl: json['remoteCelebrationUrl'] as String?,
      remoteBallUrl: json['remoteBallUrl'] as String?,
      remoteStadiumUrl: json['remoteStadiumUrl'] as String?,
      goalsTopScorer: json['goalsTopScorer'] as List<Map<String, dynamic>>?,
      assistsTopScorer: json['assistsTopScorer'] as List<Map<String, dynamic>>?,
      cleanSheets: json['cleanSheets'] as List<Map<String, dynamic>>?,
      playerOfTheMatch: json['playerOfTheMatch'] as List<Map<String, dynamic>>?,
      fixtures: json['fixtures'],
    );
  }

  /// Create SeasonDetailsModel from raw Map (for hardcoded data)
  factory SeasonDetailsModel.fromMap(Map<dynamic, dynamic> map) {
    return SeasonDetailsModel(
      winnerName: map['winnerName'] as String? ?? '',
      winnerLogo: map['winnerLogo'] as String?,
      ball: map['ball'] as String?,
      ballName: map['ballName'] as String?,
      stadiumName: map['stadium'] as String?, // Stadium name (e.g., "Wembley")
      stadium: map['stadiumImage'] as String?, // Stadium image path
      host: map['host'] as String?,
      celebrationImage: map['celebrationImage'] as String? ??
          map['bannerImage'] as String?, // Support both keys
      remoteCelebrationUrl: map['remoteCelebrationUrl'] as String?,
      remoteBallUrl: map['remoteBallUrl'] as String?,
      remoteStadiumUrl: map['remoteStadiumUrl'] as String?,
      goalsTopScorer: map['goalsTopScorer'] != null
          ? List<Map<String, dynamic>>.from(map['goalsTopScorer'])
          : null,
      assistsTopScorer: map['assistsTopScorer'] != null
          ? List<Map<String, dynamic>>.from(map['assistsTopScorer'])
          : null,
      cleanSheets: map['cleanSheets'] != null
          ? List<Map<String, dynamic>>.from(map['cleanSheets'])
          : null,
      playerOfTheMatch: map['playerOfTheMatch'] != null
          ? List<Map<String, dynamic>>.from(map['playerOfTheMatch'])
          : null,
      fixtures: map['fixtures'],
    );
  }

  /// Convert SeasonDetailsModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'winnerName': winnerName,
      'winnerLogo': winnerLogo,
      'ball': ball,
      'ballName': ballName,
      'stadiumName': stadiumName,
      'stadium': stadium,
      'host': host,
      'celebrationImage': celebrationImage,
      'remoteCelebrationUrl': remoteCelebrationUrl,
      'remoteBallUrl': remoteBallUrl,
      'remoteStadiumUrl': remoteStadiumUrl,
      'goalsTopScorer': goalsTopScorer,
      'assistsTopScorer': assistsTopScorer,
      'cleanSheets': cleanSheets,
      'playerOfTheMatch': playerOfTheMatch,
      'fixtures': fixtures,
    };
  }
}
