/// Hardcoded tournament history data
///
/// Contains historical timeline events for each tournament.
/// TODO: This data should eventually be moved to a database or API.
library;

import '../../features/history/data/models/timeline_event_model.dart';

/// Tournament history data provider
class HistoryData {
  /// Get history timeline for a tournament
  static List<TimelineEventModel> getTournamentHistory(String tournamentName) {
    switch (tournamentName) {
      case 'Premier League':
        return _getPremierLeagueHistory();
      case 'Champions League':
        return _getChampionsLeagueHistory();
      case 'World Cup':
        return _getWorldCupHistory();
      // TODO: Add other tournaments
      default:
        return [];
    }
  }

  /// Get "About" text for a tournament's history page
  static String? getHistoryAboutText(String tournamentName) {
    switch (tournamentName) {
      case 'Premier League':
        return _premierLeagueAbout;
      case 'Champions League':
        return _championsLeagueAbout;
      case 'World Cup':
        return _worldCupAbout;
      // TODO: Add other tournaments
      default:
        return null;
    }
  }

  // ========== PREMIER LEAGUE HISTORY ==========

  static const String _premierLeagueAbout =
      'The Premier League is the top tier of English football. '
      'Founded in 1992, it has become the most-watched sports league in the world.';

  static List<TimelineEventModel> _getPremierLeagueHistory() {
    return [
      const TimelineEventModel(
        year: 2025,
        title: 'Liverpool Champions',
        winner: 'Liverpool FC',
        winnerLogo: 'assets/liverpool.png',
        description: 'Liverpool reclaimed the Premier League title.',
      ),
      const TimelineEventModel(
        year: 2024,
        title: 'Manchester City 4-Peat',
        winner: 'Manchester City',
        winnerLogo: 'assets/mancity.png',
        description: 'City won their fourth consecutive title.',
      ),
      const TimelineEventModel(
        year: 2023,
        title: 'Manchester City Treble',
        winner: 'Manchester City',
        winnerLogo: 'assets/mancity.png',
        description: 'City completed the historic treble.',
      ),
      const TimelineEventModel(
        year: 2022,
        title: 'Manchester City Champions',
        winner: 'Manchester City',
        winnerLogo: 'assets/mancity.png',
      ),
      const TimelineEventModel(
        year: 2021,
        title: 'Manchester City Return',
        winner: 'Manchester City',
        winnerLogo: 'assets/mancity.png',
      ),
      const TimelineEventModel(
        year: 2020,
        title: 'Liverpool End 30-Year Wait',
        winner: 'Liverpool FC',
        winnerLogo: 'assets/liverpool.png',
        description: 'Liverpool won their first league title in 30 years.',
      ),
      // TODO: Add more historical events
    ];
  }

  // ========== CHAMPIONS LEAGUE HISTORY ==========

  static const String _championsLeagueAbout =
      'The UEFA Champions League is the most prestigious club competition in European football.';

  static List<TimelineEventModel> _getChampionsLeagueHistory() {
    return [
      // TODO: Add Champions League history
    ];
  }

  // ========== WORLD CUP HISTORY ==========

  static const String _worldCupAbout =
      'The FIFA World Cup is the most prestigious tournament in international football, '
      'held every four years since 1930.';

  static List<TimelineEventModel> _getWorldCupHistory() {
    return [
      const TimelineEventModel(
        year: 2022,
        title: 'Argentina Triumph',
        winner: 'Argentina',
        winnerLogo: 'assets/argentina.png',
        location: 'Qatar',
        description: 'Messi finally wins the World Cup.',
      ),
      const TimelineEventModel(
        year: 2018,
        title: 'France Victory',
        winner: 'France',
        winnerLogo: 'assets/france.png',
        location: 'Russia',
      ),
      const TimelineEventModel(
        year: 2014,
        title: 'Germany Fourth Title',
        winner: 'Germany',
        winnerLogo: 'assets/germany.png',
        location: 'Brazil',
      ),
      // TODO: Add more World Cup history
    ];
  }

  /// Private constructor to prevent instantiation
  HistoryData._();
}
