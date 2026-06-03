import 'package:flutter/material.dart';
import '../../widgets/network_or_asset_image.dart';
import '../../shared/data/international_player_stats.dart';

class PlayerStatsScreen extends StatefulWidget {
  final String tournamentName;
  final Color? accentColor;

  const PlayerStatsScreen({
    super.key,
    required this.tournamentName,
    this.accentColor,
  });

  @override
  State<PlayerStatsScreen> createState() => _PlayerStatsScreenState();
}

class _PlayerStatsScreenState extends State<PlayerStatsScreen>
    with SingleTickerProviderStateMixin {
  late int selectedYear;
  late List<int> availableYears;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    availableYears =
        InternationalPlayerStats.getAvailableYears(widget.tournamentName);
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

  @override
  Widget build(BuildContext context) {
    final stats =
        InternationalPlayerStats.getStats(widget.tournamentName, selectedYear);

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F11),
      body: CustomScrollView(
        slivers: [
          // Premium App Bar
          _buildSliverAppBar(),

          // Year Selector
          SliverToBoxAdapter(
            child: _buildYearSelector(),
          ),

          // Stats Overview Cards
          if (stats != null) ...[
            SliverToBoxAdapter(
              child: _buildStatsOverview(stats),
            ),

            // Player Lists
            ..._buildPlayerStatsSections(stats),
          ] else
            SliverFillRemaining(
              child: _buildNoDataState(),
            ),

          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 30),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: const Color(0xFF0F0F11),
      foregroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          'Player Statistics',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 22,
            shadows: [
              Shadow(
                color: _accent.withOpacity(0.5),
                blurRadius: 20,
              ),
            ],
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _accent.withOpacity(0.2),
                const Color(0xFF0F0F11),
              ],
            ),
          ),
          child: Stack(
            children: [
              // Animated particles
              ...List.generate(15, (index) {
                return AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    final progress =
                        (_animationController.value + index * 0.1) % 1.0;
                    final x =
                        (index * 50.0) % MediaQuery.of(context).size.width;
                    final y = 30 + (progress * 90);

                    return Positioned(
                      left: x,
                      top: y,
                      child: Opacity(
                        opacity: (1 - progress) * 0.3,
                        child: Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _accent,
                            boxShadow: [
                              BoxShadow(
                                color: _accent.withOpacity(0.5),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildYearSelector() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _accent.withOpacity(0.1),
            _accent.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _accent.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: _accent.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today,
            color: _accent,
            size: 20,
          ),
          const SizedBox(width: 12),
          Text(
            'Season',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: _accent.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _accent.withOpacity(0.4),
                width: 1,
              ),
            ),
            child: DropdownButton<int>(
              value: selectedYear,
              underline: const SizedBox(),
              dropdownColor: const Color(0xFF1A1A1D),
              icon: Icon(Icons.arrow_drop_down, color: _accent),
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
              items: availableYears
                  .map((year) => DropdownMenuItem(
                        value: year,
                        child: Text('$year'),
                      ))
                  .toList(),
              onChanged: (year) {
                if (year != null) {
                  setState(() {
                    selectedYear = year;
                    _animationController.forward(from: 0.0);
                  });
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsOverview(Map<String, dynamic> stats) {
    final categories = [
      {
        'title': 'Top Scorers',
        'key': 'topScorers',
        'icon': Icons.sports_soccer,
        'emoji': '⚽',
        'color': const Color(0xFFEF4444),
      },
      {
        'title': 'Top Assisters',
        'key': 'topAssists',
        'icon': Icons.bolt,
        'emoji': '🎯',
        'color': const Color(0xFF3B82F6),
      },
      {
        'title': 'Clean Sheets',
        'key': 'cleanSheets',
        'icon': Icons.shield,
        'emoji': '🧤',
        'color': const Color(0xFF10B981),
      },
      {
        'title': 'Player of Tournament',
        'key': 'playerOfTournament',
        'icon': Icons.emoji_events,
        'emoji': '🏆',
        'color': const Color(0xFFF59E0B),
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Statistics Overview',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.5,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              final data = stats[category['key']] as List? ?? [];

              return _buildOverviewCard(
                title: category['title'] as String,
                count: data.length,
                icon: category['icon'] as IconData,
                emoji: category['emoji'] as String,
                color: category['color'] as Color,
                index: index,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard({
    required String title,
    required int count,
    required IconData icon,
    required String emoji,
    required Color color,
    required int index,
  }) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final delay = index * 0.1;
        final progress = (_animationController.value - delay).clamp(0.0, 1.0);
        final scale = Tween<double>(begin: 0.8, end: 1.0).evaluate(
          CurvedAnimation(
            parent: AlwaysStoppedAnimation(progress),
            curve: Curves.easeOutBack,
          ),
        );
        final opacity = progress;

        return Opacity(
          opacity: opacity,
          child: Transform.scale(
            scale: scale,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    color.withOpacity(0.2),
                    color.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: color.withOpacity(0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.2),
                    blurRadius: 15,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, color: color, size: 20),
                      ),
                      Text(
                        emoji,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$count',
                        style: TextStyle(
                          color: color,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildPlayerStatsSections(Map<String, dynamic> stats) {
    return [
      // Top Scorers
      if (stats['topScorers'] != null &&
          (stats['topScorers'] as List).isNotEmpty)
        SliverToBoxAdapter(
          child: _buildStatSection(
            title: 'Top Scorers',
            icon: Icons.sports_soccer,
            emoji: '⚽',
            color: const Color(0xFFEF4444),
            players: stats['topScorers'] as List,
            statType: 'goals',
          ),
        ),

      // Top Assisters
      if (stats['topAssists'] != null &&
          (stats['topAssists'] as List).isNotEmpty)
        SliverToBoxAdapter(
          child: _buildStatSection(
            title: 'Top Assisters',
            icon: Icons.bolt,
            emoji: '🎯',
            color: const Color(0xFF3B82F6),
            players: stats['topAssists'] as List,
            statType: 'assists',
          ),
        ),

      // Clean Sheets
      if (stats['cleanSheets'] != null &&
          (stats['cleanSheets'] as List).isNotEmpty)
        SliverToBoxAdapter(
          child: _buildStatSection(
            title: 'Clean Sheets',
            icon: Icons.shield,
            emoji: '🧤',
            color: const Color(0xFF10B981),
            players: stats['cleanSheets'] as List,
            statType: 'clean sheets',
          ),
        ),

      // Player of Tournament
      if (stats['playerOfTournament'] != null &&
          (stats['playerOfTournament'] as List).isNotEmpty)
        SliverToBoxAdapter(
          child: _buildStatSection(
            title: 'Player of the Tournament',
            icon: Icons.emoji_events,
            emoji: '🏆',
            color: const Color(0xFFF59E0B),
            players: stats['playerOfTournament'] as List,
            statType: 'awards',
          ),
        ),
    ];
  }

  Widget _buildStatSection({
    required String title,
    required IconData icon,
    required String emoji,
    required Color color,
    required List players,
    required String statType,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.6)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              Text(
                emoji,
                style: const TextStyle(fontSize: 28),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Player Cards
          ...List.generate(players.length, (index) {
            final player = players[index] as Map<String, dynamic>;
            return _buildPlayerCard(
              player: player,
              index: index,
              color: color,
              statType: statType,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPlayerCard({
    required Map<String, dynamic> player,
    required int index,
    required Color color,
    required String statType,
  }) {
    final name = player['name']?.toString() ?? 'Unknown';
    final team = player['team']?.toString() ?? '';
    final value = player['value']?.toString() ?? '0';
    final image = player['image']?.toString() ?? '';

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final delay = index * 0.05;
        final progress = (_animationController.value - delay).clamp(0.0, 1.0);
        final slideX = Tween<double>(begin: -50, end: 0).evaluate(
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
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF1A1A1D),
                    const Color(0xFF16161A),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: color.withOpacity(0.2),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.1),
                    blurRadius: 15,
                    spreadRadius: 1,
                  ),
                  const BoxShadow(
                    color: Colors.black45,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Rank Badge
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          color,
                          color.withOpacity(0.7),
                        ],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.4),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Player Image
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          color.withOpacity(0.3),
                          color.withOpacity(0.1),
                        ],
                      ),
                      border: Border.all(
                        color: color.withOpacity(0.5),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.3),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: image.isNotEmpty
                          ? NetworkOrAssetImage(
                              assetPath: image,
                              fit: BoxFit.cover,
                              placeholder: _buildPlaceholder(color),
                            )
                          : _buildPlaceholder(color),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Player Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            letterSpacing: 0.3,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        if (team.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.flag,
                                color: color.withOpacity(0.7),
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  team,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.6),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Stat Value
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          color.withOpacity(0.2),
                          color.withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: color.withOpacity(0.4),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      value,
                      style: TextStyle(
                        color: color,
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

  Widget _buildPlaceholder(Color color) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withOpacity(0.2),
            color.withOpacity(0.05),
          ],
        ),
      ),
      child: Icon(
        Icons.person,
        size: 32,
        color: color.withOpacity(0.5),
      ),
    );
  }

  Widget _buildNoDataState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  _accent.withOpacity(0.2),
                  _accent.withOpacity(0.05),
                ],
              ),
            ),
            child: Icon(
              Icons.analytics_outlined,
              size: 80,
              color: _accent.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No Statistics Available',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Player stats for this season\nare not yet available',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
