// moved from lib/fixtures.dart
import 'package:flutter/material.dart';
import '../season/seasondetailscreen.dart';

class FullFixturesScreen extends StatefulWidget {
  final List<OldMatchFixture> fixtures;
  final String? tournamentName;
  final Color? accentColor;

  const FullFixturesScreen(
      {super.key,
      required this.fixtures,
      this.tournamentName,
      this.accentColor});

  @override
  State<FullFixturesScreen> createState() => _FullFixturesScreenState();
}

class _FullFixturesScreenState extends State<FullFixturesScreen> {
  // Year selection removed as not needed

  @override
  void initState() {
    super.initState();
    // No year selector needed; keep minimal init
  }

  Color get _accent => widget.accentColor ?? const Color(0xFFCED8FF);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
                backgroundColor: _accent,
                elevation: 0,
                centerTitle: true,
                foregroundColor: Colors.white,
                title: Text("${widget.tournamentName ?? 'Tournament'} Fixtures",
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5)),
                bottom: const TabBar(
                  indicatorColor: Colors.white,
                  indicatorWeight: 3,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white70,
                  labelStyle: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      letterSpacing: 0.3),
                  tabs: [Tab(text: "Group Stage"), Tab(text: "Knockout Stage")],
                )),
            body: Column(
              children: [
                Expanded(
                  child: Container(
                      decoration: const BoxDecoration(
                          gradient: LinearGradient(
                              colors: [Color(0xFFF5F7FA), Colors.white],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: [0.0, 0.3])),
                      child: TabBarView(children: [
                        GroupStageTab(
                          accent: _accent,
                          fixtures: widget.fixtures,
                        ),
                        KnockoutStageTab(
                          accent: _accent,
                          fixtures: widget.fixtures,
                        )
                      ])),
                ),
              ],
            )));
  }
}

class GroupStageTab extends StatefulWidget {
  final Color accent;
  final List<OldMatchFixture> fixtures;

  const GroupStageTab({
    super.key,
    required this.accent,
    required this.fixtures,
  });

  @override
  State<GroupStageTab> createState() => _GroupStageTabState();
}

class _GroupStageTabState extends State<GroupStageTab> {
  final Set<String> _expandedGroups = {'Group A'};

  final List<OldMatchFixture> groupFixtures = [
    // GROUP A
    OldMatchFixture(
        round: 'Group A',
        homeTeam: 'Qatar',
        awayTeam: 'Ecuador',
        score: '0 - 2',
        date: '20 Nov 2022',
        stadium: 'Al Bayt Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group A',
        homeTeam: 'Senegal',
        awayTeam: 'Netherlands',
        score: '0 - 2',
        date: '21 Nov 2022',
        stadium: 'Al Thumama Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group A',
        homeTeam: 'Qatar',
        awayTeam: 'Senegal',
        score: '1 - 3',
        date: '25 Nov 2022',
        stadium: 'Al Thumama Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group A',
        homeTeam: 'Netherlands',
        awayTeam: 'Ecuador',
        score: '1 - 1',
        date: '25 Nov 2022',
        stadium: 'Khalifa International Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group A',
        homeTeam: 'Netherlands',
        awayTeam: 'Qatar',
        score: '2 - 0',
        date: '29 Nov 2022',
        stadium: 'Al Bayt Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group A',
        homeTeam: 'Ecuador',
        awayTeam: 'Senegal',
        score: '1 - 2',
        date: '29 Nov 2022',
        stadium: 'Khalifa International Stadium',
        matchStatus: 'FT'),

    // GROUP B
    OldMatchFixture(
        round: 'Group B',
        homeTeam: 'England',
        awayTeam: 'Iran',
        score: '6 - 2',
        date: '21 Nov 2022',
        stadium: 'Khalifa International Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group B',
        homeTeam: 'USA',
        awayTeam: 'Wales',
        score: '1 - 1',
        date: '21 Nov 2022',
        stadium: 'Ahmad Bin Ali Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group B',
        homeTeam: 'Wales',
        awayTeam: 'Iran',
        score: '0 - 2',
        date: '25 Nov 2022',
        stadium: 'Ahmad Bin Ali Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group B',
        homeTeam: 'England',
        awayTeam: 'USA',
        score: '0 - 0',
        date: '25 Nov 2022',
        stadium: 'Al Bayt Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group B',
        homeTeam: 'Wales',
        awayTeam: 'England',
        score: '0 - 3',
        date: '29 Nov 2022',
        stadium: 'Ahmad Bin Ali Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group B',
        homeTeam: 'Iran',
        awayTeam: 'USA',
        score: '0 - 1',
        date: '29 Nov 2022',
        stadium: 'Al Thumama Stadium',
        matchStatus: 'FT'),

    // GROUP C
    OldMatchFixture(
        round: 'Group C',
        homeTeam: 'Argentina',
        awayTeam: 'Saudi Arabia',
        score: '1 - 2',
        date: '22 Nov 2022',
        stadium: 'Lusail Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group C',
        homeTeam: 'Mexico',
        awayTeam: 'Poland',
        score: '0 - 0',
        date: '22 Nov 2022',
        stadium: 'Stadium 974',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group C',
        homeTeam: 'Poland',
        awayTeam: 'Saudi Arabia',
        score: '2 - 0',
        date: '26 Nov 2022',
        stadium: 'Education City Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group C',
        homeTeam: 'Argentina',
        awayTeam: 'Mexico',
        score: '2 - 0',
        date: '26 Nov 2022',
        stadium: 'Lusail Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group C',
        homeTeam: 'Poland',
        awayTeam: 'Argentina',
        score: '0 - 2',
        date: '30 Nov 2022',
        stadium: 'Stadium 974',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group C',
        homeTeam: 'Saudi Arabia',
        awayTeam: 'Mexico',
        score: '1 - 2',
        date: '30 Nov 2022',
        stadium: 'Lusail Stadium',
        matchStatus: 'FT'),

    // GROUP D
    OldMatchFixture(
        round: 'Group D',
        homeTeam: 'France',
        awayTeam: 'Australia',
        score: '4 - 1',
        date: '22 Nov 2022',
        stadium: 'Al Janoub Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group D',
        homeTeam: 'Denmark',
        awayTeam: 'Tunisia',
        score: '0 - 0',
        date: '22 Nov 2022',
        stadium: 'Education City Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group D',
        homeTeam: 'Tunisia',
        awayTeam: 'Australia',
        score: '0 - 1',
        date: '26 Nov 2022',
        stadium: 'Al Janoub Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group D',
        homeTeam: 'France',
        awayTeam: 'Denmark',
        score: '2 - 1',
        date: '26 Nov 2022',
        stadium: 'Stadium 974',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group D',
        homeTeam: 'Australia',
        awayTeam: 'Denmark',
        score: '1 - 0',
        date: '30 Nov 2022',
        stadium: 'Al Janoub Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group D',
        homeTeam: 'Tunisia',
        awayTeam: 'France',
        score: '1 - 0',
        date: '30 Nov 2022',
        stadium: 'Education City Stadium',
        matchStatus: 'FT'),

    // GROUP E
    OldMatchFixture(
        round: 'Group E',
        homeTeam: 'Germany',
        awayTeam: 'Japan',
        score: '1 - 2',
        date: '23 Nov 2022',
        stadium: 'Khalifa International Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group E',
        homeTeam: 'Spain',
        awayTeam: 'Costa Rica',
        score: '7 - 0',
        date: '23 Nov 2022',
        stadium: 'Al Thumama Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group E',
        homeTeam: 'Japan',
        awayTeam: 'Costa Rica',
        score: '0 - 1',
        date: '27 Nov 2022',
        stadium: 'Ahmad Bin Ali Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group E',
        homeTeam: 'Spain',
        awayTeam: 'Germany',
        score: '1 - 1',
        date: '27 Nov 2022',
        stadium: 'Al Bayt Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group E',
        homeTeam: 'Japan',
        awayTeam: 'Spain',
        score: '2 - 1',
        date: '1 Dec 2022',
        stadium: 'Khalifa International Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group E',
        homeTeam: 'Costa Rica',
        awayTeam: 'Germany',
        score: '2 - 4',
        date: '1 Dec 2022',
        stadium: 'Al Bayt Stadium',
        matchStatus: 'FT'),

    // GROUP F
    OldMatchFixture(
        round: 'Group F',
        homeTeam: 'Morocco',
        awayTeam: 'Croatia',
        score: '0 - 0',
        date: '23 Nov 2022',
        stadium: 'Al Bayt Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group F',
        homeTeam: 'Belgium',
        awayTeam: 'Canada',
        score: '1 - 0',
        date: '23 Nov 2022',
        stadium: 'Ahmad Bin Ali Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group F',
        homeTeam: 'Belgium',
        awayTeam: 'Morocco',
        score: '0 - 2',
        date: '27 Nov 2022',
        stadium: 'Al Thumama Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group F',
        homeTeam: 'Croatia',
        awayTeam: 'Canada',
        score: '4 - 1',
        date: '27 Nov 2022',
        stadium: 'Khalifa International Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group F',
        homeTeam: 'Croatia',
        awayTeam: 'Belgium',
        score: '0 - 0',
        date: '1 Dec 2022',
        stadium: 'Ahmad Bin Ali Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group F',
        homeTeam: 'Canada',
        awayTeam: 'Morocco',
        score: '1 - 2',
        date: '1 Dec 2022',
        stadium: 'Al Thumama Stadium',
        matchStatus: 'FT'),

    // GROUP G
    OldMatchFixture(
        round: 'Group G',
        homeTeam: 'Switzerland',
        awayTeam: 'Cameroon',
        score: '1 - 0',
        date: '24 Nov 2022',
        stadium: 'Al Janoub Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group G',
        homeTeam: 'Brazil',
        awayTeam: 'Serbia',
        score: '2 - 0',
        date: '24 Nov 2022',
        stadium: 'Lusail Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group G',
        homeTeam: 'Cameroon',
        awayTeam: 'Serbia',
        score: '3 - 3',
        date: '28 Nov 2022',
        stadium: 'Al Janoub Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group G',
        homeTeam: 'Brazil',
        awayTeam: 'Switzerland',
        score: '1 - 0',
        date: '28 Nov 2022',
        stadium: 'Stadium 974',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group G',
        homeTeam: 'Serbia',
        awayTeam: 'Switzerland',
        score: '2 - 3',
        date: '2 Dec 2022',
        stadium: 'Stadium 974',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group G',
        homeTeam: 'Cameroon',
        awayTeam: 'Brazil',
        score: '1 - 0',
        date: '2 Dec 2022',
        stadium: 'Lusail Stadium',
        matchStatus: 'FT'),

    // GROUP H
    OldMatchFixture(
        round: 'Group H',
        homeTeam: 'Uruguay',
        awayTeam: 'South Korea',
        score: '0 - 0',
        date: '24 Nov 2022',
        stadium: 'Education City Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group H',
        homeTeam: 'Portugal',
        awayTeam: 'Ghana',
        score: '3 - 2',
        date: '24 Nov 2022',
        stadium: 'Stadium 974',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group H',
        homeTeam: 'South Korea',
        awayTeam: 'Ghana',
        score: '2 - 3',
        date: '28 Nov 2022',
        stadium: 'Education City Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group H',
        homeTeam: 'Portugal',
        awayTeam: 'Uruguay',
        score: '2 - 0',
        date: '28 Nov 2022',
        stadium: 'Lusail Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group H',
        homeTeam: 'Ghana',
        awayTeam: 'Uruguay',
        score: '0 - 2',
        date: '2 Dec 2022',
        stadium: 'Al Janoub Stadium',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Group H',
        homeTeam: 'South Korea',
        awayTeam: 'Portugal',
        score: '2 - 1',
        date: '2 Dec 2022',
        stadium: 'Education City Stadium',
        matchStatus: 'FT'),
  ];

  @override
  Widget build(BuildContext context) {
    // Use fixtures from parameter if available, otherwise use default
    final displayFixtures =
        widget.fixtures.isNotEmpty ? widget.fixtures : groupFixtures;

    // Group fixtures by round
    final Map<String, List<OldMatchFixture>> groupedFixtures = {};
    for (var match in displayFixtures) {
      if (!groupedFixtures.containsKey(match.round)) {
        groupedFixtures[match.round] = [];
      }
      groupedFixtures[match.round]!.add(match);
    }

    return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        itemCount: groupedFixtures.length,
        itemBuilder: (context, index) {
          final group = groupedFixtures.keys.elementAt(index);
          final matches = groupedFixtures[group]!;
          return _buildGroupSection(group, matches);
        });
  }

  Widget _buildGroupSection(String group, List<OldMatchFixture> matches) {
    final isExpanded = _expandedGroups.contains(group);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Group Header - Tappable
          InkWell(
            onTap: () {
              setState(() {
                if (isExpanded) {
                  _expandedGroups.remove(group);
                } else {
                  _expandedGroups.add(group);
                }
              });
            },
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: widget.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border:
                    Border.all(color: widget.accent.withOpacity(0.2), width: 1),
              ),
              child: Row(
                children: [
                  Icon(Icons.sports_soccer, color: widget.accent, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      group,
                      style: TextStyle(
                        color: widget.accent,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: widget.accent,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),

          // Matches - Collapsible with animation
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: isExpanded
                ? Column(
                    children: [
                      const SizedBox(height: 12),
                      ...matches
                          .map((match) => _buildFixtureCard(match, false))
                          .toList(),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildFixtureCard(OldMatchFixture match, bool isFinal) {
    return Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: widget.accent.withOpacity(isFinal ? 0.12 : 0.04),
                  blurRadius: isFinal ? 16 : 12,
                  offset: Offset(0, isFinal ? 6 : 4))
            ]),
        child: Column(children: [
          // Round header with gradient
          Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [widget.accent, widget.accent.withOpacity(0.85)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isFinal)
                    const Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: Icon(Icons.emoji_events,
                            color: Colors.white, size: 17)),
                  Icon(Icons.sports_soccer,
                      color: Colors.white.withOpacity(0.9), size: 16),
                  const SizedBox(width: 8),
                  Text(match.round,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3)),
                ],
              )),

          // Match content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(children: [
              // Teams and Score
              Row(
                children: [
                  // Home team
                  Expanded(
                    child: _teamWithLogo(match, true),
                  ),

                  // Score in middle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            widget.accent.withOpacity(0.08),
                            widget.accent.withOpacity(0.12)
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        match.score,
                        style: TextStyle(
                          color: widget.accent.withOpacity(0.95),
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),

                  // Away team
                  Expanded(
                    child: _teamWithLogo(match, false),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Date and Stadium info
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.calendar_today,
                            size: 13, color: Colors.grey.shade600),
                        const SizedBox(width: 6),
                        Text(match.date,
                            style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: 12,
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on,
                            size: 13, color: Colors.grey.shade600),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(match.stadium,
                              style: TextStyle(
                                  color: Colors.grey.shade700,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ]));
  }

  // Helper to get team logo path from team name
  String? _getTeamLogo(String teamName) {
    final normalizedName = teamName.toLowerCase().replaceAll(' ', '');
    final logoMap = {
      // Club teams
      'liverpool': 'assets/liverpool.png',
      'napoli': 'assets/napoli.png',
      'realmadrid': 'assets/realmadrid.png',
      'psg': 'assets/psg.png',
      'chelsea': 'assets/chelsea.png',
      'mancity': 'assets/mancity.png',
      'manchestercity': 'assets/mancity.png',
      'barcelona': 'assets/barcelona.png',
      'bayernmunich': 'assets/bayernmunich.png',
      'bayern': 'assets/bayernmunich.png',
      'intermilan': 'assets/intermilan.png',
      'inter': 'assets/intermilan.png',
      'acmilan': 'assets/acmilan.png',
      'milan': 'assets/acmilan.png',
      'atletico': 'assets/atletico.png',
      'atleticomadrid': 'assets/atletico.png',
      'juventus': 'assets/juventus.png',
      'roma': 'assets/roma.png',
      'tottenham': 'assets/tottenham.png',
      'sevilla': 'assets/sevilla.png',
      'villarreal': 'assets/villarreal.png',
      'frankfurt': 'assets/frankfurt.png',
      'westham': 'assets/westham.png',
      'olympiacos': 'assets/olympiacos.png',
      'atlanta': 'assets/atlanta.png',
      'bayerleverkusen': 'assets/bayerleverkusen.png',
      'bayer': 'assets/bayerleverkusen.png',
      'lille': 'assets/lille.png',
      // National teams (World Cup 2022)
      'argentina': 'assets/argentina.png',
      'france': 'assets/france.png',
      'brazil': 'assets/brazil.png',
      'spain': 'assets/spain.png',
      'portugal': 'assets/portugal.png',
      'germany': 'assets/germany.png',
      'senegal': 'assets/senegal.png',
      'australia': 'assets/australia.png',
      'japan': 'assets/japan.png',
      'algeria': 'assets/algeria.png',
    };
    return logoMap[normalizedName];
  }

  // Widget to display team with logo and name
  Widget _teamWithLogo(OldMatchFixture match, bool isHome) {
    final teamName = isHome ? match.homeTeam : match.awayTeam;
    final logoPath = isHome ? match.homeTeamLogo : match.awayTeamLogo;
    final fallbackLogo = _getTeamLogo(teamName);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border:
                Border.all(color: widget.accent.withOpacity(0.12), width: 2),
            boxShadow: [
              BoxShadow(
                color: widget.accent.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 3),
              )
            ],
          ),
          child: (logoPath != null || fallbackLogo != null)
              ? ClipOval(
                  child: Image.asset(
                    logoPath ?? fallbackLogo!,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.shield,
                        color: widget.accent.withOpacity(0.4),
                        size: 28),
                  ),
                )
              : Icon(Icons.shield,
                  color: widget.accent.withOpacity(0.4), size: 28),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 95,
          child: Text(
            teamName,
            style: TextStyle(
              color: Colors.grey.shade800,
              fontWeight: FontWeight.w700,
              fontSize: 12.5,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}

class KnockoutStageTab extends StatefulWidget {
  final Color accent;
  final List<OldMatchFixture> fixtures;

  const KnockoutStageTab({
    super.key,
    required this.accent,
    required this.fixtures,
  });

  @override
  State<KnockoutStageTab> createState() => _KnockoutStageTabState();
}

class _KnockoutStageTabState extends State<KnockoutStageTab> {
  final Set<String> _expandedRounds = {'Final', 'Semi Finals'};

  final List<OldMatchFixture> knockoutFixtures = [
    // Round of 16 - FIFA World Cup 2022
    OldMatchFixture(
        round: 'Round of 16',
        homeTeam: 'Netherlands',
        awayTeam: 'USA',
        score: '3 - 1',
        date: '3 Dec 2022',
        stadium: 'Khalifa International Stadium',
        time: '16:00',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Round of 16',
        homeTeam: 'Argentina',
        awayTeam: 'Australia',
        score: '2 - 1',
        date: '3 Dec 2022',
        stadium: 'Ahmad bin Ali Stadium',
        time: '20:00',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Round of 16',
        homeTeam: 'France',
        awayTeam: 'Poland',
        score: '3 - 1',
        date: '4 Dec 2022',
        stadium: 'Al Thumama Stadium',
        time: '16:00',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Round of 16',
        homeTeam: 'England',
        awayTeam: 'Senegal',
        score: '3 - 0',
        date: '4 Dec 2022',
        stadium: 'Al Bayt Stadium',
        time: '20:00',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Round of 16',
        homeTeam: 'Japan',
        awayTeam: 'Croatia',
        score: '1 - 1',
        date: '5 Dec 2022',
        stadium: 'Al Janoub Stadium',
        time: '16:00',
        matchStatus: 'PEN',
        aggregate: '1 - 3 (Pens)',
        winnerTeam: 'Croatia'),
    OldMatchFixture(
        round: 'Round of 16',
        homeTeam: 'Brazil',
        awayTeam: 'South Korea',
        score: '4 - 1',
        date: '5 Dec 2022',
        stadium: 'Stadium 974',
        time: '20:00',
        matchStatus: 'FT'),
    OldMatchFixture(
        round: 'Round of 16',
        homeTeam: 'Morocco',
        awayTeam: 'Spain',
        score: '0 - 0',
        date: '6 Dec 2022',
        stadium: 'Education City Stadium',
        time: '16:00',
        matchStatus: 'PEN',
        aggregate: '3 - 0 (Pens)',
        winnerTeam: 'Morocco'),
    OldMatchFixture(
        round: 'Round of 16',
        homeTeam: 'Portugal',
        awayTeam: 'Switzerland',
        score: '6 - 1',
        date: '6 Dec 2022',
        stadium: 'Lusail Stadium',
        time: '20:00',
        matchStatus: 'FT'),

    // Quarter Finals
    OldMatchFixture(
        round: 'Quarter Final',
        homeTeam: 'Croatia',
        awayTeam: 'Brazil',
        score: '1 - 1',
        date: '9 Dec 2022',
        stadium: 'Education City Stadium',
        time: '16:00',
        matchStatus: 'PEN',
        aggregate: '4 - 2 (Pens)',
        winnerTeam: 'Croatia'),
    OldMatchFixture(
        round: 'Quarter Final',
        homeTeam: 'Netherlands',
        awayTeam: 'Argentina',
        score: '2 - 2',
        date: '9 Dec 2022',
        stadium: 'Lusail Stadium',
        time: '20:00',
        matchStatus: 'PEN',
        aggregate: '3 - 4 (Pens)',
        winnerTeam: 'Argentina'),
    OldMatchFixture(
        round: 'Quarter Final',
        homeTeam: 'Morocco',
        awayTeam: 'Portugal',
        score: '1 - 0',
        date: '10 Dec 2022',
        stadium: 'Al Thumama Stadium',
        time: '16:00',
        matchStatus: 'FT',
        winnerTeam: 'Morocco'),
    OldMatchFixture(
        round: 'Quarter Final',
        homeTeam: 'England',
        awayTeam: 'France',
        score: '1 - 2',
        date: '10 Dec 2022',
        stadium: 'Al Bayt Stadium',
        time: '20:00',
        matchStatus: 'FT',
        winnerTeam: 'France'),

    // Semi Finals
    OldMatchFixture(
        round: 'Semi Final',
        homeTeam: 'Argentina',
        awayTeam: 'Croatia',
        score: '3 - 0',
        date: '13 Dec 2022',
        stadium: 'Lusail Stadium',
        time: '20:00',
        matchStatus: 'FT',
        winnerTeam: 'Argentina'),
    OldMatchFixture(
        round: 'Semi Final',
        homeTeam: 'France',
        awayTeam: 'Morocco',
        score: '2 - 0',
        date: '14 Dec 2022',
        stadium: 'Al Bayt Stadium',
        time: '20:00',
        matchStatus: 'FT',
        winnerTeam: 'France'),

    // Third Place
    OldMatchFixture(
        round: 'Third Place',
        homeTeam: 'Croatia',
        awayTeam: 'Morocco',
        score: '2 - 1',
        date: '17 Dec 2022',
        stadium: 'Khalifa International Stadium',
        time: '16:00',
        matchStatus: 'FT',
        winnerTeam: 'Croatia'),

    // Final
    OldMatchFixture(
        round: 'Final',
        homeTeam: 'Argentina',
        awayTeam: 'France',
        score: '3 - 3',
        date: '18 Dec 2022',
        stadium: 'Lusail Stadium',
        time: '16:00',
        matchStatus: 'PEN',
        aggregate: '4 - 2 (Pens)',
        winnerTeam: 'Argentina'),
  ];

  @override
  Widget build(BuildContext context) {
    // Use fixtures from parameter if available, otherwise use default
    final displayFixtures =
        widget.fixtures.isNotEmpty ? widget.fixtures : knockoutFixtures;

    // Group fixtures by round
    final groupedFixtures = <String, List<OldMatchFixture>>{};
    for (final fixture in displayFixtures) {
      if (!groupedFixtures.containsKey(fixture.round)) {
        groupedFixtures[fixture.round] = [];
      }
      groupedFixtures[fixture.round]!.add(fixture);
    }

    return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        itemCount: groupedFixtures.length,
        itemBuilder: (context, index) {
          final round = groupedFixtures.keys.elementAt(index);
          final matches = groupedFixtures[round]!;
          final isFinal = round.toLowerCase().contains('final') &&
              !round.toLowerCase().contains('semi');

          return _buildRoundSection(round, matches, isFinal);
        });
  }

  Widget _buildRoundSection(
      String round, List<OldMatchFixture> matches, bool isFinal) {
    final isExpanded = _expandedRounds.contains(round);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Round Header - Tappable
          InkWell(
            onTap: () {
              setState(() {
                if (isExpanded) {
                  _expandedRounds.remove(round);
                } else {
                  _expandedRounds.add(round);
                }
              });
            },
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: widget.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border:
                    Border.all(color: widget.accent.withOpacity(0.2), width: 1),
              ),
              child: Row(
                children: [
                  if (isFinal)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Icon(Icons.emoji_events,
                          color: widget.accent, size: 18),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Icon(Icons.sports_soccer,
                          color: widget.accent, size: 16),
                    ),
                  Expanded(
                    child: Text(
                      round,
                      style: TextStyle(
                        color: widget.accent,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: widget.accent,
                    size: 24,
                  ),
                ],
              ),
            ),
          ),

          // Matches - Collapsible with animation
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: isExpanded
                ? Column(
                    children: [
                      const SizedBox(height: 12),
                      ...matches
                          .map((match) => _buildFixtureCard(match, isFinal))
                          .toList(),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildFixtureCard(OldMatchFixture match, bool isFinal) {
    final bool hasAggregate =
        match.aggregate != null && match.aggregate!.isNotEmpty;
    final bool hasWinner =
        match.winnerTeam != null && match.winnerTeam!.isNotEmpty;

    return Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200, width: 1),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 2))
            ]),
        child: Column(children: [
          // Status Badge at Top
          if (match.matchStatus != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: _getStatusColor(match.matchStatus!),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    match.matchStatus == 'FT'
                        ? Icons.check_circle
                        : match.matchStatus == 'PEN'
                            ? Icons.sports_soccer
                            : Icons.access_time,
                    color: Colors.white,
                    size: 14,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    match.matchStatus!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ],
              ),
            ),

          // Match leg header (if applicable)
          if (match.matchLeg != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: match.matchStatus != null
                    ? BorderRadius.zero
                    : const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
              ),
              child: Text(
                match.matchLeg!,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),

          // Main Match content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              // Teams and Main Score (PRIMARY - MOST IMPORTANT)
              Row(
                children: [
                  // Home team
                  Expanded(
                    child: _teamWithLogo(match, true,
                        hasWinner && match.winnerTeam == match.homeTeam),
                  ),

                  // Main Score (LARGEST, BOLD)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      match.score,
                      style: TextStyle(
                        color: Colors.grey.shade900,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),

                  // Away team
                  Expanded(
                    child: _teamWithLogo(match, false,
                        hasWinner && match.winnerTeam == match.awayTeam),
                  ),
                ],
              ),

              // Aggregate Score (SECONDARY - smaller, below main score)
              if (hasAggregate) ...[
                const SizedBox(height: 10),
                Text(
                  'Aggregate: ${match.aggregate}',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],

              const SizedBox(height: 14),

              // Divider
              Container(
                height: 1,
                color: Colors.grey.shade200,
              ),

              const SizedBox(height: 12),

              // Match Details (TERTIARY)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Date
                  Icon(Icons.calendar_today,
                      size: 12, color: Colors.grey.shade600),
                  const SizedBox(width: 5),
                  Text(match.date,
                      style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 12,
                          fontWeight: FontWeight.w500)),

                  // Time
                  if (match.time != null) ...[
                    const SizedBox(width: 8),
                    Text('•',
                        style: TextStyle(
                            color: Colors.grey.shade400, fontSize: 12)),
                    const SizedBox(width: 8),
                    Icon(Icons.access_time,
                        size: 12, color: Colors.grey.shade600),
                    const SizedBox(width: 5),
                    Text(match.time!,
                        style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 12,
                            fontWeight: FontWeight.w500)),
                  ],
                ],
              ),

              const SizedBox(height: 8),

              // Stadium
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on,
                      size: 12, color: Colors.grey.shade600),
                  const SizedBox(width: 5),
                  Flexible(
                    child: Text(match.stadium,
                        style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 12,
                            fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1),
                  ),
                ],
              ),

              // Winner Advancement Indicator (OPTIONAL)
              if (hasWinner && match.matchLeg == 'Second Leg') ...[
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: widget.accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: widget.accent.withOpacity(0.3), width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle, color: widget.accent, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        '${match.winnerTeam} advance',
                        style: TextStyle(
                          color: widget.accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.arrow_forward, color: widget.accent, size: 14),
                    ],
                  ),
                ),
              ],
            ]),
          ),
        ]));
  }

  Color _getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'FT':
        return Colors.green.shade600;
      case 'AET':
        return Colors.orange.shade600;
      case 'PEN':
        return Colors.blue.shade600;
      default:
        return Colors.grey.shade600;
    }
  }

  // Helper to get team logo path from team name
  String? _getTeamLogo(String teamName) {
    final normalizedName = teamName.toLowerCase().replaceAll(' ', '');
    final logoMap = {
      // Club teams
      'liverpool': 'assets/liverpool.png',
      'napoli': 'assets/napoli.png',
      'realmadrid': 'assets/realmadrid.png',
      'psg': 'assets/psg.png',
      'chelsea': 'assets/chelsea.png',
      'mancity': 'assets/mancity.png',
      'manchestercity': 'assets/mancity.png',
      'barcelona': 'assets/barcelona.png',
      'bayernmunich': 'assets/bayernmunich.png',
      'bayern': 'assets/bayernmunich.png',
      'intermilan': 'assets/intermilan.png',
      'inter': 'assets/intermilan.png',
      'acmilan': 'assets/acmilan.png',
      'milan': 'assets/acmilan.png',
      'atletico': 'assets/atletico.png',
      'atleticomadrid': 'assets/atletico.png',
      'juventus': 'assets/juventus.png',
      'roma': 'assets/roma.png',
      'tottenham': 'assets/tottenham.png',
      'sevilla': 'assets/sevilla.png',
      'villarreal': 'assets/villarreal.png',
      'frankfurt': 'assets/frankfurt.png',
      'westham': 'assets/westham.png',
      'olympiacos': 'assets/olympiacos.png',
      'atlanta': 'assets/atlanta.png',
      'bayerleverkusen': 'assets/bayerleverkusen.png',
      'bayer': 'assets/bayerleverkusen.png',
      'lille': 'assets/lille.png',
      // National teams (World Cup 2022)
      'argentina': 'assets/argentina.png',
      'france': 'assets/france.png',
      'brazil': 'assets/brazil.png',
      'spain': 'assets/spain.png',
      'portugal': 'assets/portugal.png',
      'germany': 'assets/germany.png',
      'senegal': 'assets/senegal.png',
      'australia': 'assets/australia.png',
      'japan': 'assets/japan.png',
      'algeria': 'assets/algeria.png',
      'netherlands': 'assets/netherlands.png',
      'croatia': 'assets/croatia.png',
      'morocco': 'assets/morocco.png',
      'southkorea': 'assets/southkorea.png',
      'switzerland': 'assets/switzerland.png',
      'usa': 'assets/usa.png',
      'poland': 'assets/poland.png',
    };
    return logoMap[normalizedName];
  }

  // Widget to display team with logo and name
  Widget _teamWithLogo(OldMatchFixture match, bool isHome,
      [bool isWinner = false]) {
    final teamName = isHome ? match.homeTeam : match.awayTeam;
    final logoPath = isHome ? match.homeTeamLogo : match.awayTeamLogo;
    final fallbackLogo = _getTeamLogo(teamName);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Container(
              width: 56,
              height: 56,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                    color: isWinner
                        ? widget.accent.withOpacity(0.4)
                        : widget.accent.withOpacity(0.12),
                    width: isWinner ? 2.5 : 2),
                boxShadow: [
                  BoxShadow(
                    color: isWinner
                        ? widget.accent.withOpacity(0.15)
                        : widget.accent.withOpacity(0.08),
                    blurRadius: isWinner ? 10 : 8,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: (logoPath != null || fallbackLogo != null)
                  ? ClipOval(
                      child: Image.asset(
                        logoPath ?? fallbackLogo!,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.shield,
                            color: widget.accent.withOpacity(0.4),
                            size: 28),
                      ),
                    )
                  : Icon(Icons.shield,
                      color: widget.accent.withOpacity(0.4), size: 28),
            ),
            if (isWinner)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: widget.accent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 12,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 95,
          child: Text(
            teamName,
            style: TextStyle(
              color: isWinner ? widget.accent : Colors.grey.shade800,
              fontWeight: isWinner ? FontWeight.w800 : FontWeight.w700,
              fontSize: 12.5,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}
