/// Hardcoded tournament statistics data
///
/// Contains pre-calculated statistics for tournaments.
/// TODO: These should be calculated dynamically from tournament data.
library;

/// Tournament statistics data provider
class StatisticsData {
  /// Calculate statistics for a tournament
  ///
  /// This is a placeholder - in a real implementation, these would be
  /// calculated from the actual tournament data.
  static Map<String, dynamic> calculateStats(String tournamentName) {
    switch (tournamentName) {
      case 'Premier League':
        return _premierLeagueStats;
      case 'Champions League':
        return _championsLeagueStats;
      case 'World Cup':
        return _worldCupStats;
      // TODO: Add other tournaments
      default:
        return {};
    }
  }

  // ========== PREMIER LEAGUE STATS ==========

  static const Map<String, dynamic> _premierLeagueStats = {
    'totalSeasons': 6,
    'totalTeams': 20,
    'mostTitles': {
      'team': 'Manchester City',
      'count': 4,
    },
    'totalMatches': 228,
    'totalGoals': 600,
    'averageGoalsPerMatch': 2.63,
  };

  // ========== CHAMPIONS LEAGUE STATS ==========

  static const Map<String, dynamic> _championsLeagueStats = {
    'totalSeasons': 5,
    'mostTitles': {
      'team': 'Real Madrid',
      'count': 2,
    },
    'totalMatches': 125,
    'totalGoals': 350,
    'averageGoalsPerMatch': 2.8,
  };

  // ========== WORLD CUP STATS ==========

  static const Map<String, dynamic> _worldCupStats = {
    'totalTournaments': 3,
    'totalTeams': 32,
    'mostTitles': {
      'country': 'Brazil',
      'count': 5,
    },
    'totalMatches': 192,
    'totalGoals': 480,
    'averageGoalsPerMatch': 2.5,
  };

  /// Private constructor to prevent instantiation
  StatisticsData._();
}
