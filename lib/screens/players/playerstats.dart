// Premium Player Statistics Screen with Real-Time Data
import "package:flutter/material.dart";
import "../../widgets/network_or_asset_image.dart";
import "../../shared/repositories/tournament_stats_repository.dart";
import "../../shared/data/international_player_stats.dart";
import "../../shared/data/club_player_stats.dart";

class PlayerListScreen extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> players;
  final Color? accentColor;
  final String statType;
  const PlayerListScreen(
      {super.key,
      required this.title,
      required this.players,
      this.accentColor,
      this.statType = "goals"});
  Color get _accent => accentColor ?? const Color(0xFFCED8FF);
  IconData _getStatIcon() {
    switch (statType.toLowerCase()) {
      case "goals":
      case "scorer":
      case "scorers":
        return Icons.sports_soccer;
      case "assists":
      case "assister":
      case "assisters":
        return Icons.electric_bolt;
      case "cleansheets":
      case "clean sheets":
      case "cs":
        return Icons.shield;
      case "potm":
      case "mvp":
      case "tournament":
        return Icons.emoji_events;
      default:
        return Icons.star;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: _accent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF5F7FA), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.3],
          ),
        ),
        child: players.isEmpty
            ? _buildEmptyState()
            : ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: players.length,
                itemBuilder: (context, index) {
                  final p = players[index];
                  return _buildPlayerCard(p, index);
                },
              ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(_getStatIcon(), size: 80, color: Colors.grey.shade300),
      const SizedBox(height: 16),
      Text("No data available",
          style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 18,
              fontWeight: FontWeight.w600)),
      const SizedBox(height: 8),
      Text("Stats will appear here once added",
          style: TextStyle(color: Colors.grey.shade500, fontSize: 14)),
    ]));
  }

  Widget _buildPlayerCard(Map<String, dynamic> player, int index) {
    final name = player["name"]?.toString() ?? "Unknown";
    final team = player["team"]?.toString() ?? "";
    final value = player["value"]?.toString() ?? "0";
    final image = player["image"]?.toString() ?? "";

    // Medal colors for top 3
    Color? getRankColor() {
      if (index == 0) return const Color(0xFFFFD700); // Gold
      if (index == 1) return const Color(0xFFC0C0C0); // Silver
      if (index == 2) return const Color(0xFFCD7F32); // Bronze
      return null;
    }

    return Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
                color: getRankColor() != null
                    ? getRankColor()!.withOpacity(0.3)
                    : Colors.grey.shade200,
                width: 1.5),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 2))
            ]),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            // Rank Badge with medal design for top 3
            Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: getRankColor() != null
                      ? LinearGradient(
                          colors: [
                            getRankColor()!,
                            getRankColor()!.withOpacity(0.7)
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color:
                      getRankColor() == null ? _accent.withOpacity(0.1) : null,
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: getRankColor() != null
                          ? getRankColor()!.withOpacity(0.4)
                          : _accent.withOpacity(0.25),
                      width: 2),
                  boxShadow: getRankColor() != null
                      ? [
                          BoxShadow(
                              color: getRankColor()!.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2))
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Text("${index + 1}",
                    style: TextStyle(
                        color: getRankColor() != null ? Colors.white : _accent,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                        shadows: getRankColor() != null
                            ? [
                                Shadow(
                                    color: Colors.black.withOpacity(0.3),
                                    offset: const Offset(0, 1),
                                    blurRadius: 2)
                              ]
                            : null))),
            const SizedBox(width: 14),

            // Player Image
            Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade200, width: 2.5),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 6,
                          offset: const Offset(0, 2))
                    ]),
                child: ClipOval(
                    child: image.isNotEmpty
                        ? NetworkOrAssetImage(
                            assetPath: image,
                            fit: BoxFit.cover,
                            placeholder: _buildPlaceholder())
                        : _buildPlaceholder())),
            const SizedBox(width: 14),

            // Player Info
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  Text(name,
                      style: TextStyle(
                          color: Colors.grey.shade900,
                          fontWeight: FontWeight.w700,
                          fontSize: 15.5,
                          letterSpacing: 0.2),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1),
                  if (team.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.shield_outlined,
                            size: 13, color: Colors.grey.shade500),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(team,
                              style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.1),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1),
                        ),
                      ],
                    )
                  ]
                ])),
            const SizedBox(width: 10),

            // Stat Value
            Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _accent.withOpacity(0.12),
                        _accent.withOpacity(0.08)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: _accent.withOpacity(0.25), width: 1.5)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(_getStatIcon(), color: _accent, size: 16),
                  const SizedBox(width: 7),
                  Text(value,
                      style: TextStyle(
                          color: _accent,
                          fontWeight: FontWeight.w900,
                          fontSize: 17,
                          letterSpacing: 0.5))
                ]))
          ]),
        ));
  }

  Widget _buildPlaceholder() {
    return Container(
        color: Colors.grey.shade100,
        child: Icon(Icons.person, size: 24, color: Colors.grey.shade400));
  }
}

class PlayerStatsDetailScreen extends StatefulWidget {
  final Map<String, dynamic> seasonDetails;
  final String? tournamentName;
  final Color? accentColor;
  const PlayerStatsDetailScreen(
      {super.key,
      required this.seasonDetails,
      this.tournamentName,
      this.accentColor});

  @override
  State<PlayerStatsDetailScreen> createState() =>
      _PlayerStatsDetailScreenState();
}

class _PlayerStatsDetailScreenState extends State<PlayerStatsDetailScreen>
    with SingleTickerProviderStateMixin {
  late List<int> availableYears;
  late int selectedYear;
  late AnimationController _animationController;
  bool _useInternationalData = false;
  bool _useClubData = false;

  // International tournaments that have real-time data
  final List<String> _internationalTournaments = [
    'FIFA World Cup',
    'UEFA Euro',
    'Copa América',
    'AFCON',
    'Asian Cup',
  ];

  // Club tournaments that have real-time data
  final List<String> _clubTournaments = [
    'Premier League',
    'La Liga',
    'Serie A',
    'Bundesliga',
    'Ligue 1',
  ];

  @override
  void initState() {
    super.initState();

    // Check if this is an international tournament with real data
    _useInternationalData = widget.tournamentName != null &&
        _internationalTournaments.contains(widget.tournamentName) &&
        InternationalPlayerStats.hasPlayerStats(widget.tournamentName!);

    // Check if this is a club tournament with real data
    _useClubData = widget.tournamentName != null &&
        _clubTournaments.contains(widget.tournamentName) &&
        ClubPlayerStats.hasPlayerStats(widget.tournamentName!);

    // Initialize available years based on data source
    if (_useInternationalData) {
      availableYears =
          InternationalPlayerStats.getAvailableYears(widget.tournamentName!);
    } else if (_useClubData) {
      availableYears =
          ClubPlayerStats.getAvailableYears(widget.tournamentName!);
    } else if (widget.tournamentName != null &&
        widget.tournamentName!.isNotEmpty) {
      availableYears =
          TournamentStatsRepository.getAvailableYears(widget.tournamentName!);
    } else {
      availableYears = [DateTime.now().year];
    }

    selectedYear =
        availableYears.isNotEmpty ? availableYears.first : DateTime.now().year;

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Color get _accent => widget.accentColor ?? const Color(0xFF6366F1);

  List<Map<String, dynamic>> _getList(String key, {List<String>? aliases}) {
    aliases ??= [];
    for (final k in [key, ...aliases]) {
      final raw = widget.seasonDetails[k];
      if (raw is List) {
        return List<Map<String, dynamic>>.from(raw.map((item) {
          if (item is String) {
            return {"name": item, "team": "", "image": "", "value": ""};
          }
          return Map<String, dynamic>.from(item as Map);
        }));
      }
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> goals, assists, cleanSheets, potm;

    // Use international data if available
    if (_useInternationalData && widget.tournamentName != null) {
      final stats = InternationalPlayerStats.getStats(
          widget.tournamentName!, selectedYear);

      if (stats != null) {
        goals =
            (stats['topScorers'] as List?)?.cast<Map<String, dynamic>>() ?? [];
        assists =
            (stats['topAssists'] as List?)?.cast<Map<String, dynamic>>() ?? [];
        cleanSheets =
            (stats['cleanSheets'] as List?)?.cast<Map<String, dynamic>>() ?? [];
        potm = (stats['playerOfTournament'] as List?)
                ?.cast<Map<String, dynamic>>() ??
            [];
      } else {
        goals = assists = cleanSheets = potm = [];
      }
    }
    // Use club data if available
    else if (_useClubData && widget.tournamentName != null) {
      final stats =
          ClubPlayerStats.getStats(widget.tournamentName!, selectedYear);

      if (stats != null) {
        goals =
            (stats['topScorers'] as List?)?.cast<Map<String, dynamic>>() ?? [];
        assists =
            (stats['topAssists'] as List?)?.cast<Map<String, dynamic>>() ?? [];
        cleanSheets =
            (stats['cleanSheets'] as List?)?.cast<Map<String, dynamic>>() ?? [];
        potm = (stats['playerOfTournament'] as List?)
                ?.cast<Map<String, dynamic>>() ??
            [];
      } else {
        goals = assists = cleanSheets = potm = [];
      }
    }
    // Fallback to existing repository data
    else {
      goals = _getList("goals", aliases: ["topScorers", "scorers"]);
      assists = _getList("assists", aliases: ["topAssists", "assisters"]);
      cleanSheets = _getList("cleanSheets",
          aliases: ["clean_sheets", "clean sheets", "cs"]);
      potm = _getList("potm", aliases: ["playerOfTournament", "mvp", "poty"]);
    }

    final stats = [
      {
        "title": "Top Scorers",
        "icon": Icons.sports_soccer,
        "data": goals,
        "type": "goals",
      },
      {
        "title": "Top Assisters",
        "icon": Icons.electric_bolt,
        "data": assists,
        "type": "assists",
      },
      {
        "title": "Clean Sheets",
        "icon": Icons.shield,
        "data": cleanSheets,
        "type": "cleansheets",
      },
      {
        "title": "Player of Tournament",
        "icon": Icons.emoji_events,
        "data": potm,
        "type": "potm",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: _accent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: const Text(
          'Player Statistics',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 20,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
      ),
      body: CustomScrollView(
        slivers: [
          // Top spacing
          const SliverToBoxAdapter(child: SizedBox(height: 20)),

          // Stats sections
          ..._buildPlayerStatsSections(stats),

          // Bottom padding
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  List<Widget> _buildPlayerStatsSections(List<Map<String, dynamic>> stats) {
    return stats.map((stat) {
      final data = stat['data'] as List<Map<String, dynamic>>;
      if (data.isEmpty) return const SliverToBoxAdapter(child: SizedBox());

      return SliverToBoxAdapter(
        child: _buildStatSection(
          title: stat['title'] as String,
          icon: stat['icon'] as IconData,
          players: data,
          statType: stat['type'] as String,
        ),
      );
    }).toList();
  }

  Widget _buildStatSection({
    required String title,
    required IconData icon,
    required List<Map<String, dynamic>> players,
    required String statType,
  }) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Simple, clean section header
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _accent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1A1A1A),
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),

          // Player Cards - Show top 5 cleanly
          ...List.generate(players.length > 5 ? 5 : players.length, (index) {
            final player = players[index];
            return _buildPlayerCard(
              player: player,
              index: index,
            );
          }),

          // View All Button if more than 5 players
          if (players.length > 5)
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlayerListScreen(
                      title: title,
                      players: players,
                      accentColor: _accent,
                      statType: statType,
                    ),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(top: 4),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'View All ${players.length} Players',
                      style: TextStyle(
                        color: _accent,
                        fontWeight: FontWeight.w600,
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(Icons.arrow_forward, color: _accent, size: 18),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPlayerCard({
    required Map<String, dynamic> player,
    required int index,
  }) {
    final name = player['name']?.toString() ?? 'Unknown';
    final team =
        player['team']?.toString() ?? player['nationality']?.toString() ?? '';
    final value = player['value']?.toString() ?? '0';
    final image = player['image']?.toString() ?? '';

    // Medal colors for top 3
    Color? getRankColor() {
      if (index == 0) return const Color(0xFFFFD700); // Gold
      if (index == 1) return const Color(0xFFC0C0C0); // Silver
      if (index == 2) return const Color(0xFFCD7F32); // Bronze
      return null;
    }

    final isTopThree = getRankColor() != null;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final delay = index * 0.04;
        final progress = (_animationController.value - delay).clamp(0.0, 1.0);
        final slideX = Tween<double>(begin: -30, end: 0).evaluate(
          CurvedAnimation(
            parent: AlwaysStoppedAnimation(progress),
            curve: Curves.easeOut,
          ),
        );
        final opacity = progress;

        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(slideX, 0),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isTopThree
                      ? getRankColor()!.withOpacity(0.25)
                      : Colors.grey.shade200,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Clean rank number
                  SizedBox(
                    width: 32,
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: isTopThree ? getRankColor() : _accent,
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 14),

                  // Player Image
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isTopThree
                            ? getRankColor()!.withOpacity(0.3)
                            : Colors.grey.shade200,
                        width: 2,
                      ),
                    ),
                    child: ClipOval(
                      child: image.isNotEmpty
                          ? NetworkOrAssetImage(
                              assetPath: image,
                              fit: BoxFit.cover,
                              placeholder: _buildPlaceholder(),
                            )
                          : _buildPlaceholder(),
                    ),
                  ),
                  const SizedBox(width: 14),

                  // Player Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            color: Color(0xFF1A1A1A),
                            fontWeight: FontWeight.w700,
                            fontSize: 15.5,
                            height: 1.2,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        if (team.isNotEmpty) ...[
                          const SizedBox(height: 3),
                          Text(
                            team,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Stat Value - Simple and clean
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: _accent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: _accent.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      value,
                      style: TextStyle(
                        color: _accent,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: Colors.grey.shade200,
      child: Icon(
        Icons.person,
        size: 32,
        color: Colors.grey.shade400,
      ),
    );
  }
}
