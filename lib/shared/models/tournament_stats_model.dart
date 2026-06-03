/// Data models for tournament statistics and analytics
library;

/// Represents a single season's statistics for a tournament
class SeasonStats {
  final int year;
  final String tournamentName;
  final String? champion;
  final String? stadiumName;
  final String? stadiumImage;
  final int totalMatches;
  final int totalGoals;
  final int totalTeamsOrCountries;
  final double averageGoalsPerMatch;
  final List<PlayerStat> topScorers;
  final List<PlayerStat> topAssists;
  final List<PlayerStat> cleanSheets;
  final List<String> allTeams;
  final List<MatchFixture> fixtures;

  SeasonStats({
    required this.year,
    required this.tournamentName,
    this.champion,
    this.stadiumName,
    this.stadiumImage,
    this.totalMatches = 0,
    this.totalGoals = 0,
    this.totalTeamsOrCountries = 0,
    this.averageGoalsPerMatch = 0.0,
    this.topScorers = const [],
    this.topAssists = const [],
    this.cleanSheets = const [],
    this.allTeams = const [],
    this.fixtures = const [],
  });

  /// Calculate average goals per match if not provided
  factory SeasonStats.fromData({
    required int year,
    required String tournamentName,
    String? champion,
    String? stadiumName,
    String? stadiumImage,
    required int totalMatches,
    required int totalGoals,
    int totalTeamsOrCountries = 0,
    List<PlayerStat> topScorers = const [],
    List<PlayerStat> topAssists = const [],
    List<PlayerStat> cleanSheets = const [],
    List<String> allTeams = const [],
    List<MatchFixture> fixtures = const [],
  }) {
    final avgGoals = totalMatches > 0 ? totalGoals / totalMatches : 0.0;
    return SeasonStats(
      year: year,
      tournamentName: tournamentName,
      champion: champion,
      stadiumName: stadiumName,
      stadiumImage: stadiumImage,
      totalMatches: totalMatches,
      totalGoals: totalGoals,
      totalTeamsOrCountries: totalTeamsOrCountries,
      averageGoalsPerMatch: avgGoals,
      topScorers: topScorers,
      topAssists: topAssists,
      cleanSheets: cleanSheets,
      allTeams: allTeams,
      fixtures: fixtures,
    );
  }
}

/// Represents a player's statistic entry
class PlayerStat {
  final int rank;
  final String name;
  final String team;
  final int value;
  final String? image;
  final String? nationality;

  PlayerStat({
    required this.rank,
    required this.name,
    required this.team,
    required this.value,
    this.image,
    this.nationality,
  });
}

/// Represents a match fixture
class MatchFixture {
  final String round;
  final String homeTeam;
  final String awayTeam;
  final String score;
  final String date;
  final String stadium;
  final FixtureStatus status;
  final String? homeTeamLogo;
  final String? awayTeamLogo;
  final int? attendance;

  MatchFixture({
    required this.round,
    required this.homeTeam,
    required this.awayTeam,
    required this.score,
    required this.date,
    required this.stadium,
    this.status = FixtureStatus.completed,
    this.homeTeamLogo,
    this.awayTeamLogo,
    this.attendance,
  });
}

/// Status of a match fixture
enum FixtureStatus {
  scheduled,
  live,
  completed,
  postponed,
}

/// Represents tournament-level statistics across all seasons
class TournamentStats {
  final String tournamentName;
  final String type; // 'club' or 'international'
  final List<SeasonStats> seasonStats;
  final int totalSeasons;
  final int totalMatches;
  final int totalGoals;
  final double averageGoalsPerMatch;
  final Map<String, int> allTimeTopScorers; // player -> goals
  final Map<String, int> titlesByTeam; // team -> count
  final String mostSuccessfulTeam;

  TournamentStats({
    required this.tournamentName,
    required this.type,
    this.seasonStats = const [],
    this.totalSeasons = 0,
    this.totalMatches = 0,
    this.totalGoals = 0,
    this.averageGoalsPerMatch = 0.0,
    this.allTimeTopScorers = const {},
    this.titlesByTeam = const {},
    this.mostSuccessfulTeam = '',
  });

  /// Factory to calculate all-time stats from season stats
  factory TournamentStats.fromSeasons({
    required String tournamentName,
    required String type,
    required List<SeasonStats> seasonStats,
  }) {
    int totalMatches = 0;
    int totalGoals = 0;
    Map<String, int> topScorersMap = {};
    Map<String, int> titlesByTeam = {};

    for (final season in seasonStats) {
      totalMatches += season.totalMatches;
      totalGoals += season.totalGoals;

      // Aggregate top scorers
      for (final scorer in season.topScorers) {
        topScorersMap.update(
          scorer.name,
          (v) => v + scorer.value,
          ifAbsent: () => scorer.value,
        );
      }

      // Count titles
      if (season.champion != null) {
        titlesByTeam.update(
          season.champion!,
          (v) => v + 1,
          ifAbsent: () => 1,
        );
      }
    }

    final avgGoals = totalMatches > 0 ? totalGoals / totalMatches : 0.0;

    // Find most successful team
    String mostSuccessful = '';
    int maxTitles = 0;
    titlesByTeam.forEach((team, count) {
      if (count > maxTitles) {
        maxTitles = count;
        mostSuccessful = team;
      }
    });

    return TournamentStats(
      tournamentName: tournamentName,
      type: type,
      seasonStats: seasonStats,
      totalSeasons: seasonStats.length,
      totalMatches: totalMatches,
      totalGoals: totalGoals,
      averageGoalsPerMatch: avgGoals,
      allTimeTopScorers: topScorersMap,
      titlesByTeam: titlesByTeam,
      mostSuccessfulTeam: mostSuccessful,
    );
  }
}

/// Represents goal distribution data for charts
class GoalDistributionData {
  final String label;
  final int value;
  final String? color;

  GoalDistributionData({
    required this.label,
    required this.value,
    this.color,
  });
}

/// Represents year-based summary statistics
class YearSummaryStats {
  final int year;
  final String? champion;
  final String? champLogoPath;
  final int matchesInYear;
  final int goalsInYear;
  final int topScorerGoals;
  final String? topScorerName;
  final String? topScorerTeam;

  YearSummaryStats({
    required this.year,
    this.champion,
    this.champLogoPath,
    this.matchesInYear = 0,
    this.goalsInYear = 0,
    this.topScorerGoals = 0,
    this.topScorerName,
    this.topScorerTeam,
  });
}
