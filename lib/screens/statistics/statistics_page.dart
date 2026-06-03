// moved from lib/statistics_page.dart
import 'package:flutter/material.dart';
import '../../features/tournament/domain/entities/tournament.dart';
import '../../core/theme/tournament_colors.dart';
import '../../shared/data/tournament_historical_data.dart';

class StatisticsPage extends StatefulWidget {
  final Tournament tournament;
  const StatisticsPage({super.key, required this.tournament});
  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  late HistoricalTournamentStats? _historicalStats;

  @override
  void initState() {
    super.initState();
    // Fetch complete historical tournament stats from inception to 2025
    _historicalStats =
        TournamentHistoricalData.getHistoricalStats(widget.tournament.name);
  }

  @override
  Widget build(BuildContext context) {
    final accent =
        TournamentColors.getPrimaryColorFromGradient(widget.tournament.name);
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > 600;

    // If no historical data available, show message
    if (_historicalStats == null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF8F9FA),
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.grey.shade900),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text('Statistics',
              style: TextStyle(
                  color: Colors.grey.shade900,
                  fontWeight: FontWeight.w800,
                  fontSize: 18)),
        ),
        body: Center(
          child: Text(
            'No historical data available for this tournament',
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ),
      );
    }

    // Use historical statistics
    final stats = _historicalStats!;
    int totalSeasons = stats.totalSeasons;
    int totalMatches = stats.totalMatches;
    int totalGoals = stats.totalGoals;
    double avgGoalsPerMatch = stats.avgGoalsPerMatch;
    int totalTeams = stats.totalTeams;
    int firstEdition = stats.inceptionYear;
    int latestEdition = stats.latestYear;
    int tournamentSpan = stats.tournamentSpan;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.grey.shade900),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Statistics',
            style: TextStyle(
                color: Colors.grey.shade900,
                fontWeight: FontWeight.w800,
                fontSize: 18)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tournament Identity Header (Compact)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: accent.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset(
                      widget.tournament.logoPath,
                      fit: BoxFit.contain,
                      errorBuilder: (c, e, s) =>
                          Icon(Icons.emoji_events, size: 24, color: accent),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.tournament.name,
                          style: TextStyle(
                            color: Colors.grey.shade900,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            height: 1.2,
                          ),
                        ),
                        Text(
                          'ALL-TIME RECORDS',
                          style: TextStyle(
                            color: accent,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                            height: 1.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // DATA HERO SECTION - Full width, accent background
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
              decoration: BoxDecoration(
                color: accent.withOpacity(0.04),
                border: Border(
                  top: BorderSide(color: accent.withOpacity(0.1), width: 1),
                  bottom: BorderSide(color: accent.withOpacity(0.1), width: 1),
                ),
              ),
              child: Column(
                children: [
                  // Primary hero stats row
                  Row(
                    children: [
                      Expanded(
                        child: _buildHeroStat(
                          totalMatches.toString(),
                          'MATCHES',
                          accent,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 60,
                        color: accent.withOpacity(0.15),
                      ),
                      Expanded(
                        child: _buildHeroStat(
                          totalGoals.toString(),
                          'GOALS',
                          accent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  // Secondary hero stats row
                  Row(
                    children: [
                      Expanded(
                        child: _buildHeroStat(
                          totalSeasons.toString(),
                          'SEASONS',
                          accent,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 60,
                        color: accent.withOpacity(0.15),
                      ),
                      Expanded(
                        child: _buildHeroStat(
                          totalTeams.toString(),
                          'TEAMS',
                          accent,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // STAT CLUSTERS - Two column layout on wide screens
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: isWideScreen
                  ? _buildTwoColumnLayout(
                      accent,
                      totalMatches,
                      totalGoals,
                      avgGoalsPerMatch,
                      firstEdition,
                      latestEdition,
                      totalSeasons,
                      tournamentSpan,
                    )
                  : _buildSingleColumnLayout(
                      accent,
                      totalMatches,
                      totalGoals,
                      avgGoalsPerMatch,
                      firstEdition,
                      latestEdition,
                      totalSeasons,
                      tournamentSpan,
                    ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroStat(String value, String label, Color accent) {
    return Column(
      children: [
        TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 1200),
          tween: Tween(begin: 0, end: double.tryParse(value) ?? 0),
          curve: Curves.easeOutCubic,
          builder: (context, animatedValue, child) {
            return Text(
              animatedValue.toInt().toString(),
              style: TextStyle(
                color: accent,
                fontSize: 48,
                fontWeight: FontWeight.w900,
                letterSpacing: -2,
                height: 1.0,
              ),
            );
          },
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
            height: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildSingleColumnLayout(
    Color accent,
    int totalMatches,
    int totalGoals,
    double avgGoalsPerMatch,
    int firstEdition,
    int latestEdition,
    int totalSeasons,
    int tournamentSpan,
  ) {
    final stats = _historicalStats!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Scoring Records Cluster
        _buildClusterHeader('SCORING RECORDS', accent),
        const SizedBox(height: 16),
        _buildStatCluster([
          _StatRecord(
              'Avg Goals per Match', avgGoalsPerMatch.toStringAsFixed(2)),
          _StatRecord(
            'Avg Goals per Edition',
            stats.avgGoalsPerSeason.toStringAsFixed(1),
          ),
          _StatRecord(
            'Total Goals Scored',
            totalGoals.toString(),
          ),
        ], accent),

        const SizedBox(height: 32),

        // Competition Overview Cluster
        _buildClusterHeader('COMPETITION OVERVIEW', accent),
        const SizedBox(height: 16),
        _buildStatCluster([
          _StatRecord('First Edition', '$firstEdition'),
          _StatRecord('Latest Edition', '$latestEdition'),
          _StatRecord('Tournament Span', '$tournamentSpan years'),
        ], accent),

        const SizedBox(height: 32),

        // Team Records Cluster
        if (stats.titlesByTeam.isNotEmpty) ...[
          _buildClusterHeader('TEAM RECORDS', accent),
          const SizedBox(height: 16),
          _buildTeamRecordsCluster(accent),
          const SizedBox(height: 32),
        ],

        // Player Records Cluster
        if (stats.topScorers.isNotEmpty) ...[
          _buildClusterHeader('PLAYER RECORDS', accent),
          const SizedBox(height: 16),
          _buildPlayerRecordsCluster(accent),
          const SizedBox(height: 32),
        ],

        // Full Leaderboards
        if (stats.topScorers.isNotEmpty) ...[
          _buildClusterHeader('TOP SCORERS', accent),
          const SizedBox(height: 16),
          _buildCompactLeaderboard(accent),
        ],
      ],
    );
  }

  Widget _buildTwoColumnLayout(
    Color accent,
    int totalMatches,
    int totalGoals,
    double avgGoalsPerMatch,
    int firstEdition,
    int latestEdition,
    int totalSeasons,
    int tournamentSpan,
  ) {
    final stats = _historicalStats!;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Scoring Records
              _buildClusterHeader('SCORING RECORDS', accent),
              const SizedBox(height: 16),
              _buildStatCluster([
                _StatRecord(
                    'Avg Goals per Match', avgGoalsPerMatch.toStringAsFixed(2)),
                _StatRecord(
                  'Avg Goals per Edition',
                  stats.avgGoalsPerSeason.toStringAsFixed(1),
                ),
                _StatRecord(
                  'Total Goals Scored',
                  totalGoals.toString(),
                ),
              ], accent),

              const SizedBox(height: 32),

              // Team Records
              if (stats.titlesByTeam.isNotEmpty) ...[
                _buildClusterHeader('TEAM RECORDS', accent),
                const SizedBox(height: 16),
                _buildTeamRecordsCluster(accent),
              ],
            ],
          ),
        ),

        const SizedBox(width: 24),

        // Right Column
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Competition Overview
              _buildClusterHeader('COMPETITION OVERVIEW', accent),
              const SizedBox(height: 16),
              _buildStatCluster([
                _StatRecord('First Edition', '$firstEdition'),
                _StatRecord('Latest Edition', '$latestEdition'),
                _StatRecord('Tournament Span', '$tournamentSpan years'),
              ], accent),

              const SizedBox(height: 32),

              // Player Records
              if (stats.topScorers.isNotEmpty) ...[
                _buildClusterHeader('PLAYER RECORDS', accent),
                const SizedBox(height: 16),
                _buildPlayerRecordsCluster(accent),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildClusterHeader(String title, Color accent) {
    return Text(
      title,
      style: TextStyle(
        color: accent,
        fontSize: 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.8,
        height: 1.0,
      ),
    );
  }

  Widget _buildStatCluster(List<_StatRecord> records, Color accent) {
    return Column(
      children: records.asMap().entries.map((entry) {
        final index = entry.key;
        final record = entry.value;
        final isLast = index == records.length - 1;

        return Column(
          children: [
            _buildInlineRecord(record.label, record.value, accent),
            if (!isLast)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Divider(height: 1, color: Colors.grey.shade200),
              ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildInlineRecord(String label, String value, Color accent) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 3,
              child: Text(
                label,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.grey.shade900,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamRecordsCluster(Color accent) {
    final stats = _historicalStats!;
    final mostSuccessful = stats.mostSuccessfulTeam;
    final titles = stats.titlesByTeam[mostSuccessful] ?? 0;

    final sortedTeams = stats.titlesByTeam.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Column(
      children: [
        // Featured: Most Successful
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: accent.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: accent.withOpacity(0.15), width: 1),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.emoji_events, color: accent, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MOST SUCCESSFUL',
                      style: TextStyle(
                        color: accent,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      mostSuccessful.isNotEmpty ? mostSuccessful : 'N/A',
                      style: TextStyle(
                        color: Colors.grey.shade900,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Text(
                '$titles',
                style: TextStyle(
                  color: accent,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Top 5 titles list
        ...sortedTeams.take(5).toList().asMap().entries.map((entry) {
          final index = entry.key;
          final team = entry.value;
          final isLast = index == 4 || index == sortedTeams.length - 1;

          return Column(
            children: [
              _buildInlineRecord(team.key, '${team.value}', accent),
              if (!isLast)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Divider(height: 1, color: Colors.grey.shade200),
                ),
            ],
          );
        }).toList(),
      ],
    );
  }

  Widget _buildPlayerRecordsCluster(Color accent) {
    final stats = _historicalStats!;
    final topScorerEntry = stats.topScorers.entries.isNotEmpty
        ? stats.topScorers.entries.reduce((a, b) => a.value > b.value ? a : b)
        : null;

    if (topScorerEntry == null) return const SizedBox.shrink();

    final sortedScorers = stats.topScorers.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Column(
      children: [
        // Featured: Top Scorer
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: accent.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: accent.withOpacity(0.15), width: 1),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.sports_soccer, color: accent, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TOP SCORER',
                      style: TextStyle(
                        color: accent,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      topScorerEntry.key,
                      style: TextStyle(
                        color: Colors.grey.shade900,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Text(
                '${topScorerEntry.value}',
                style: TextStyle(
                  color: accent,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Top 5 scorers list
        ...sortedScorers.skip(1).take(4).toList().asMap().entries.map((entry) {
          final index = entry.key;
          final scorer = entry.value;
          final isLast = index == 3;

          return Column(
            children: [
              _buildInlineRecord(scorer.key, '${scorer.value}', accent),
              if (!isLast)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Divider(height: 1, color: Colors.grey.shade200),
                ),
            ],
          );
        }).toList(),
      ],
    );
  }

  Widget _buildCompactLeaderboard(Color accent) {
    final stats = _historicalStats!;
    final scorers = stats.topScorers.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final topScorers = scorers.take(10).toList();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),
      child: Column(
        children: topScorers.asMap().entries.map((entry) {
          final index = entry.key;
          final scorer = entry.value;
          final isLast = index == topScorers.length - 1;
          final isTopThree = index < 3;

          return InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(index == 0 ? 12 : 0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                border: isLast
                    ? null
                    : Border(
                        bottom:
                            BorderSide(color: Colors.grey.shade100, width: 1),
                      ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 28,
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: isTopThree ? accent : Colors.grey.shade500,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      scorer.key,
                      style: TextStyle(
                        color: Colors.grey.shade900,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '${scorer.value}',
                    style: TextStyle(
                      color: isTopThree ? accent : Colors.grey.shade700,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _StatRecord {
  final String label;
  final String value;
  _StatRecord(this.label, this.value);
}
