/// Repository for accessing tournament statistics and real-time data
library;

import '../../shared/data/tournament_data.dart';
import '../../shared/models/tournament_stats_model.dart';

/// Repository for calculating and providing tournament statistics
class TournamentStatsRepository {
  /// Get statistics for a specific tournament and year
  static SeasonStats getSeasonStats(String tournamentName, int year) {
    final tournaments = TournamentData.getAllTournaments();
    final tournament = tournaments.firstWhere((t) => t.name == tournamentName);

    final seasonDetails = tournament.seasonDetails[year];
    if (seasonDetails == null) {
      return SeasonStats.fromData(
        year: year,
        tournamentName: tournamentName,
        totalMatches: 0,
        totalGoals: 0,
      );
    }

    // Extract data from seasonDetails
    final champion = seasonDetails.winnerName;
    final stadiumName = seasonDetails.stadiumName ?? 'Unknown';
    final stadiumImage = seasonDetails.stadium;

    // Get player stats from season details
    final topScorers =
        _extractPlayerStats(seasonDetails.goalsTopScorer ?? [], 1);
    final assists =
        _extractPlayerStats(seasonDetails.assistsTopScorer ?? [], 2);
    final cleanSheets = _extractPlayerStats(seasonDetails.cleanSheets ?? [], 3);

    // Calculate estimated statistics based on data available
    // For now, we'll estimate based on typical tournament patterns
    final totalMatches = _estimateTotalMatches(tournamentName);
    final totalGoals = _estimateTotalGoals(tournamentName, year);
    final totalTeams = _estimateTotalTeams(tournamentName);

    return SeasonStats.fromData(
      year: year,
      tournamentName: tournamentName,
      champion: champion,
      stadiumName: stadiumName,
      stadiumImage: stadiumImage,
      totalMatches: totalMatches,
      totalGoals: totalGoals,
      totalTeamsOrCountries: totalTeams,
      topScorers: topScorers,
      topAssists: assists,
      cleanSheets: cleanSheets,
    );
  }

  /// Get all season statistics for a tournament
  static TournamentStats getTournamentStats(String tournamentName) {
    final tournaments = TournamentData.getAllTournaments();
    final tournament = tournaments.firstWhere((t) => t.name == tournamentName);

    final seasonStatsList = <SeasonStats>[];
    for (final year in tournament.years) {
      final stats = getSeasonStats(tournamentName, year);
      seasonStatsList.add(stats);
    }

    return TournamentStats.fromSeasons(
      tournamentName: tournamentName,
      type: tournament.type,
      seasonStats: seasonStatsList,
    );
  }

  /// Get all years available for a tournament
  static List<int> getAvailableYears(String tournamentName) {
    final tournaments = TournamentData.getAllTournaments();
    final tournament = tournaments.firstWhere((t) => t.name == tournamentName);
    return tournament.years;
  }

  /// Get statistics comparison between multiple years
  static List<YearSummaryStats> getYearComparison(
      String tournamentName, List<int> years) {
    return years.map((year) {
      final stats = getSeasonStats(tournamentName, year);
      final topScorer =
          stats.topScorers.isNotEmpty ? stats.topScorers.first : null;

      return YearSummaryStats(
        year: year,
        champion: stats.champion,
        matchesInYear: stats.totalMatches,
        goalsInYear: stats.totalGoals,
        topScorerGoals: topScorer?.value ?? 0,
        topScorerName: topScorer?.name,
        topScorerTeam: topScorer?.team,
      );
    }).toList();
  }

  /// Extract player statistics from raw data
  static List<PlayerStat> _extractPlayerStats(dynamic raw, int rankStartIndex) {
    if (raw is! List) return [];

    final result = <PlayerStat>[];
    int rank = rankStartIndex;

    for (final item in raw) {
      if (item is String) {
        result.add(PlayerStat(
          rank: rank++,
          name: item,
          team: '',
          value: 0,
        ));
      } else if (item is Map<String, dynamic>) {
        result.add(PlayerStat(
          rank: rank++,
          name: item['name']?.toString() ?? 'Unknown',
          team: item['team']?.toString() ?? '',
          value: int.tryParse(item['value']?.toString() ?? '0') ?? 0,
          image: item['image']?.toString(),
          nationality: item['nationality']?.toString(),
        ));
      }
    }

    return result;
  }

  /// Estimate total matches for tournament type
  static int _estimateTotalMatches(String tournamentName) {
    final lower = tournamentName.toLowerCase();
    if (lower.contains('premier') ||
        lower.contains('laliga') ||
        lower.contains('serie') ||
        lower.contains('bundesliga') ||
        lower.contains('ligue')) {
      return 380; // League season
    } else if (lower.contains('champions') || lower.contains('europa')) {
      return 125; // European club competition
    } else if (lower.contains('conference')) {
      return 100;
    } else if (lower.contains('world cup')) {
      return 64;
    } else if (lower.contains('euro')) {
      return 51;
    } else if (lower.contains('afcon')) {
      return 52;
    } else if (lower.contains('asian')) {
      return 52;
    } else if (lower.contains('copa')) {
      return 32;
    }
    return 100;
  }

  /// Estimate total goals for tournament
  static int _estimateTotalGoals(String tournamentName, int year) {
    final matchCount = _estimateTotalMatches(tournamentName);
    final lower = tournamentName.toLowerCase();

    // Adjust average goals per match based on tournament
    double avgGoals = 2.5;
    if (lower.contains('premier') || lower.contains('laliga')) {
      avgGoals = 2.8;
    } else if (lower.contains('champions')) {
      avgGoals = 2.6;
    } else if (lower.contains('world cup')) {
      avgGoals = 2.5;
    }

    return (matchCount * avgGoals).toInt();
  }

  /// Estimate total teams/countries for tournament
  static int _estimateTotalTeams(String tournamentName) {
    final lower = tournamentName.toLowerCase();
    if (lower.contains('premier') ||
        lower.contains('laliga') ||
        lower.contains('serie') ||
        lower.contains('bundesliga') ||
        lower.contains('ligue')) {
      return 20; // League teams
    } else if (lower.contains('champions') || lower.contains('europa')) {
      return 32; // European competition
    } else if (lower.contains('conference')) {
      return 32;
    } else if (lower.contains('world cup')) {
      return 32;
    } else if (lower.contains('euro')) {
      return 24;
    } else if (lower.contains('afcon') ||
        lower.contains('asian') ||
        lower.contains('copa')) {
      return 24;
    }
    return 20;
  }
}
