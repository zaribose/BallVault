// lib/features/tournament/domain/entities/season_details.dart

import 'package:equatable/equatable.dart';

/// SeasonDetails entity - represents details of a specific tournament season
///
/// This is a domain entity - NO JSON serialization, NO Flutter dependencies.
class SeasonDetails extends Equatable {
  /// Winner name (team or country)
  final String winnerName;

  /// Optional winner logo/flag path
  final String? winnerLogo;

  /// Ball/match ball image path
  final String? ball;

  /// Ball/match ball name (e.g., "Nike Flight 2023-24")
  final String? ballName;

  /// Stadium name (e.g., "Wembley Stadium")
  final String? stadiumName;

  /// Stadium image path
  final String? stadium;

  /// Host country/city name
  final String? host;

  /// Celebration image path
  final String? celebrationImage;

  /// Remote URL for celebration image (Firebase hosting)
  final String? remoteCelebrationUrl;

  /// Remote URL for ball image
  final String? remoteBallUrl;

  /// Remote URL for stadium image
  final String? remoteStadiumUrl;

  /// Goals top scorer data (list of player stats)
  final List<Map<String, dynamic>>? goalsTopScorer;

  /// Assists top scorer data
  final List<Map<String, dynamic>>? assistsTopScorer;

  /// Clean sheets data
  final List<Map<String, dynamic>>? cleanSheets;

  /// Player of the match data
  final List<Map<String, dynamic>>? playerOfTheMatch;

  /// Match fixtures data
  final dynamic fixtures; // Can be List or Map

  const SeasonDetails({
    required this.winnerName,
    this.winnerLogo,
    this.ball,
    this.ballName,
    this.stadiumName,
    this.stadium,
    this.host,
    this.celebrationImage,
    this.remoteCelebrationUrl,
    this.remoteBallUrl,
    this.remoteStadiumUrl,
    this.goalsTopScorer,
    this.assistsTopScorer,
    this.cleanSheets,
    this.playerOfTheMatch,
    this.fixtures,
  });

  /// Check if player stats are available
  bool get hasPlayerStats =>
      (goalsTopScorer?.isNotEmpty ?? false) ||
      (assistsTopScorer?.isNotEmpty ?? false) ||
      (cleanSheets?.isNotEmpty ?? false) ||
      (playerOfTheMatch?.isNotEmpty ?? false);

  /// Check if fixtures are available
  bool get hasFixtures => fixtures != null;

  /// Check if celebration image is available
  bool get hasCelebrationImage =>
      celebrationImage != null || remoteCelebrationUrl != null;

  /// Check if ball image is available
  bool get hasBallImage => ball != null || remoteBallUrl != null;

  /// Check if stadium image is available
  bool get hasStadiumImage => stadium != null || remoteStadiumUrl != null;

  @override
  List<Object?> get props => [
        winnerName,
        winnerLogo,
        ball,
        ballName,
        stadiumName,
        stadium,
        host,
        celebrationImage,
        remoteCelebrationUrl,
        remoteBallUrl,
        remoteStadiumUrl,
        goalsTopScorer,
        assistsTopScorer,
        cleanSheets,
        playerOfTheMatch,
        fixtures,
      ];

  @override
  bool get stringify => true;
}
