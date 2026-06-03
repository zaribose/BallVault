// lib/history_page.dart
import 'package:flutter/material.dart';
import '../../features/tournament/domain/entities/tournament.dart';
import '../../core/widgets/network_or_asset_image.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/tournament_colors.dart';

class HistoryPage extends StatefulWidget {
  final Tournament tournament;

  const HistoryPage({super.key, required this.tournament});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.85,
      initialPage: 0,
    )..addListener(() {
        if (mounted) {
          setState(() {
            _currentPage = _pageController.page?.round() ?? 0;
          });
        }
      });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent =
        TournamentColors.getPrimaryColorFromGradient(widget.tournament.name);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: TournamentColors.getPrimaryColorFromGradient(
            widget.tournament.name),
        elevation: 0,
        title: Text(
          "${widget.tournament.name} History",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
      body: Container(
        // Plain white background, no gradient
        color: Colors.white,
        child: CustomScrollView(
          slivers: [
            // Trophy header
            SliverToBoxAdapter(
              child: Container(
                height: 280,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.accentFor(widget.tournament.name)
                          .withOpacity(0.25),
                      blurRadius: 16,
                      spreadRadius: 2,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Stack(
                          children: [
                            Container(color: Colors.white),
                            Positioned(
                              top: -50,
                              right: -50,
                              child: Container(
                                width: 150,
                                height: 150,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: accent.withOpacity(0.05),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: -30,
                              left: -30,
                              child: Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: accent.withOpacity(0.08),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Center(
                      child: NetworkOrAssetImage(
                        imagePath: widget.tournament.trophy,
                        height: 160,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.grey.shade200,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 4,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: accent,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "About",
                                style: TextStyle(
                                  color: accent,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _getHistoryText(widget.tournament.name),
                            style: TextStyle(
                              color: Colors.grey.shade800,
                              height: 1.6,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    Container(
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            accent.withOpacity(0.08),
                            accent.withOpacity(0.03),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: accent.withOpacity(0.25),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: accent.withOpacity(0.1),
                            blurRadius: 15,
                            spreadRadius: 1,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: accent.withOpacity(0.15),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: accent.withOpacity(0.3),
                                width: 2,
                              ),
                            ),
                            child: Icon(Icons.timeline_rounded,
                                color: accent, size: 24),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Historical Timeline",
                                  style: TextStyle(
                                    color: Colors.grey.shade900,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 19,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Swipe to explore milestones",
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: accent,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: accent.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.auto_stories,
                                    color: Colors.white, size: 16),
                                SizedBox(width: 6),
                                Text(
                                  "Story",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    _buildFloatingCarousel(
                        context, widget.tournament.name, accent),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingCarousel(
    BuildContext context,
    String tournamentName,
    Color accent,
  ) {
    final items = _getTimelineData(tournamentName);

    return SizedBox(
      height: 500,
      child: PageView.builder(
        controller: _pageController,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: _pageController,
            builder: (context, child) {
              double value = 1.0;
              if (_pageController.position.haveDimensions) {
                value = (_pageController.page ?? 0) - index;
                value = (1 - (value.abs() * 0.3)).clamp(0.7, 1.0);
              }

              return Center(
                child: Transform.scale(
                  scale: value,
                  child: Opacity(
                    opacity: value,
                    child: child,
                  ),
                ),
              );
            },
            child: _buildTimelineCard(
              items[index],
              accent,
              index == _currentPage,
            ),
          );
        },
      ),
    );
  }

  Widget _buildTimelineCard(
    Map<String, String> item,
    Color accent,
    bool isActive,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(isActive ? 0.25 : 0.15),
            blurRadius: isActive ? 30 : 20,
            spreadRadius: isActive ? 5 : 2,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withOpacity(0.05),
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            left: -30,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withOpacity(0.08),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        accent.withOpacity(0.9),
                        accent.withOpacity(0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Text(
                    item['year']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 32,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Container(
                  width: 60,
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        accent.withOpacity(0.3),
                        accent.withOpacity(0.8),
                        accent.withOpacity(0.3),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  item['event']!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey.shade800,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    height: 1.6,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _getTimelineData(widget.tournament.name).length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: index == _currentPage ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: index == _currentPage
                            ? accent
                            : accent.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getHistoryText(String name) {
    switch (name) {
      case "Premier League":
        return "The Premier League was founded in 1992 when England's top-tier clubs broke away from the Football League to capitalize on lucrative television rights deals. This revolutionary move transformed English football forever. The competition quickly became the most-watched and commercially successful league in world football, attracting global superstars and generating billions in revenue.\n\nDominant eras have defined its history: Manchester United's dynasty under Sir Alex Ferguson (1993-2013) brought 13 titles. Arsenal's 'Invincibles' went unbeaten in 2003-04. Chelsea's Roman Abramovich era ushered in unprecedented spending. Manchester City's recent dominance under Pep Guardiola has set new standards. The league has produced legendary moments like Sergio Agüero's 93:20 goal, Leicester City's miraculous 5000-1 title win in 2016, and Liverpool's emotional first championship in 30 years. With intense competition, world-class talent, and passionate fan culture, the Premier League continues to set the benchmark for domestic football excellence.";
      default:
        return "This tournament carries a rich history filled with rivalries, legends, and unforgettable moments. Over time, it has grown into an important part of global football culture.";
    }
  }

  List<Map<String, String>> _getTimelineData(String tournamentName) {
    switch (tournamentName) {
      case "Premier League":
        return [
          {"year": "1992", "event": "Premier League founded by breakaway clubs"},
          {"year": "1996", "event": "Manchester United's double and Cantona era"},
          {"year": "1999", "event": "Manchester United's historic treble season"},
          {"year": "2003", "event": "Roman Abramovich purchases Chelsea"},
          {"year": "2004", "event": "Arsenal's Invincibles - unbeaten champions"},
          {"year": "2008", "event": "Abu Dhabi takeover of Manchester City"},
          {"year": "2012", "event": "Agüero's 93:20 - City's dramatic title win"},
          {"year": "2016", "event": "Leicester City's miraculous 5000-1 triumph"},
          {"year": "2018", "event": "Manchester City hit 100 points under Pep"},
          {"year": "2020", "event": "Liverpool end 30-year title drought"},
        ];
      
      case "La Liga":
        return [
          {"year": "1929", "event": "La Liga founded with 10 clubs"},
          {"year": "1960", "event": "Real Madrid win 5th straight European Cup"},
          {"year": "1992", "event": "Dream Team - Barcelona's first European Cup"},
          {"year": "2000", "event": "Galácticos era begins with Figo signing"},
          {"year": "2009", "event": "Barcelona's sextuple under Guardiola"},
          {"year": "2014", "event": "Atlético Madrid break duopoly with title"},
          {"year": "2017", "event": "Real Madrid's Champions League three-peat"},
          {"year": "2021", "event": "Messi's emotional Barcelona departure"},
          {"year": "2023", "event": "Barcelona return to dominance post-rebuild"},
        ];
      
      case "Serie A":
        return [
          {"year": "1898", "event": "Italian championship founded"},
          {"year": "1985", "event": "Heysel tragedy changes European football"},
          {"year": "1987", "event": "Maradona leads Napoli to first Scudetto"},
          {"year": "1990", "event": "Italy hosts legendary World Cup"},
          {"year": "1994", "event": "AC Milan's invincible Champions League run"},
          {"year": "2006", "event": "Calciopoli scandal rocks Italian football"},
          {"year": "2010", "event": "Inter Milan's historic treble under Mourinho"},
          {"year": "2020", "event": "Juventus' 9-year dynasty ends"},
          {"year": "2023", "event": "Napoli's emotional first title in 33 years"},
        ];
      
      case "Bundesliga":
        return [
          {"year": "1963", "event": "Bundesliga founded replacing Oberliga"},
          {"year": "1974", "event": "Bayern Munich begin European dominance"},
          {"year": "1990", "event": "German reunification expands league"},
          {"year": "1997", "event": "Borussia Dortmund's Champions League glory"},
          {"year": "2013", "event": "Bayern's treble and Wembley triumph"},
          {"year": "2013", "event": "Dortmund and Bayern's all-German CL final"},
          {"year": "2020", "event": "Bayern complete second treble"},
          {"year": "2024", "event": "Bayer Leverkusen's unbeaten season miracle"},
        ];
      
      case "Ligue 1":
        return [
          {"year": "1932", "event": "French professional league established"},
          {"year": "1976", "event": "Saint-Étienne's dominant decade"},
          {"year": "1993", "event": "Marseille's Champions League triumph"},
          {"year": "2001", "event": "Lyon dynasty begins - 7 straight titles"},
          {"year": "2011", "event": "QSI purchases Paris Saint-Germain"},
          {"year": "2017", "event": "Monaco's young talents stun Europe"},
          {"year": "2017", "event": "Neymar and Mbappé arrive in Paris"},
          {"year": "2020", "event": "PSG reach first Champions League final"},
        ];tState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.85,
      initialPage: 0,
    )..addListener(() {
        if (mounted) {
          setState(() {
            _currentPage = _pageController.page?.round() ?? 0;
          });
        }
      });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent =
        TournamentColors.getPrimaryColorFromGradient(widget.tournament.name);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: TournamentColors.getPrimaryColorFromGradient(
            widget.tournament.name),
        elevation: 0,
        title: Text(
          "${widget.tournament.name} History",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
      body: Container(
        // Plain white background, no gradient
        color: Colors.white,
        child: CustomScrollView(
          slivers: [
            // Trophy header with improved design
            SliverToBoxAdapter(
              child: Container(
                height: 280,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.accentFor(widget.tournament.name)
                          .withOpacity(0.25),
                      blurRadius: 16,
                      spreadRadius: 2,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Background with gradient and decorative circles
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Stack(
                          children: [
                            // Base background (no gradient)
                            Container(color: Colors.white),
                            // Decorative circle - top right
                            Positioned(
                              top: -50,
                              right: -50,
                              child: Container(
                                width: 150,
                                height: 150,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: accent.withOpacity(0.08),
                                ),
                              ),
                            ),
                            // Decorative circle - bottom left
                            Positioned(
                              bottom: -30,
                              left: -30,
                              child: Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: accent.withOpacity(0.06),
                                ),
                              ),
                            ),
                            // Small decorative circle
                            Positioned(
                              top: 60,
                              left: 40,
                              child: Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: accent.withOpacity(0.04),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Trophy image container
                    Positioned.fill(
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        child: NetworkOrAssetImage(
                          remoteUrl: '',
                          assetPath: widget.tournament.trophyPath,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    // Tournament badge overlay
                    Positioned(
                      left: 16,
                      bottom: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.accentFor(widget.tournament.name),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.asset(
                                widget.tournament.logoPath,
                                width: 24,
                                height: 24,
                                errorBuilder: (c, e, s) => const Icon(
                                    Icons.emoji_events,
                                    size: 24,
                                    color: Colors.white),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Flexible(
                              child: Text(
                                widget.tournament.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                  letterSpacing: 0.3,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Main content: history text + timeline
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    // HISTORY CARD with improved design
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: accent.withOpacity(0.2),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: accent.withOpacity(0.12),
                            blurRadius: 12,
                            spreadRadius: 1,
                            offset: const Offset(0, 4),
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 4,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: accent,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "About",
                                style: TextStyle(
                                  color: accent,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _getHistoryText(widget.tournament.name),
                            style: TextStyle(
                              color: Colors.grey.shade800,
                              height: 1.6,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Timeline header card with premium design
                    Container(
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            accent.withOpacity(0.08),
                            accent.withOpacity(0.03),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: accent.withOpacity(0.25),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: accent.withOpacity(0.1),
                            blurRadius: 15,
                            spreadRadius: 1,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: accent.withOpacity(0.15),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: accent.withOpacity(0.3),
                                width: 2,
                              ),
                            ),
                            child: Icon(Icons.timeline_rounded,
                                color: accent, size: 24),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Historical Timeline",
                                  style: TextStyle(
                                    color: Colors.grey.shade900,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 19,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Swipe to explore milestones",
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: accent,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: accent.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.auto_stories,
                                    color: Colors.white, size: 16),
                                SizedBox(width: 6),
                                Text(
                                  "Story",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Floating card carousel timeline
                    _buildFloatingCarousel(
                        context, widget.tournament.name, accent),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Floating Card Carousel Timeline ----------
  Widget _buildFloatingCarousel(
    BuildContext context,
    String tournamentName,
    Color accent,
  ) {
    final items = _getTimelineData(tournamentName);

    return SizedBox(
      height: 500,
      child: PageView.builder(
        controller: _pageController,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: _pageController,
            builder: (context, child) {
              double value = 1.0;
              if (_pageController.position.haveDimensions) {
                value = (_pageController.page ?? 0) - index;
                value = (1 - (value.abs() * 0.3)).clamp(0.7, 1.0);
              }

              return Center(
                child: Transform.scale(
                  scale: value,
                  child: Opacity(
                    opacity: value,
                    child: child,
                  ),
                ),
              );
            },
            child: _buildTimelineCard(
              items[index],
              accent,
              index == _currentPage,
            ),
          );
        },
      ),
    );
  }

  // ---------- Individual Timeline Card ----------
  Widget _buildTimelineCard(
    Map<String, String> item,
    Color accent,
    bool isActive,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(isActive ? 0.25 : 0.15),
            blurRadius: isActive ? 30 : 20,
            spreadRadius: isActive ? 5 : 2,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background decorative circles
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withOpacity(0.05),
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            left: -30,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withOpacity(0.08),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Year badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        accent.withOpacity(0.9),
                        accent.withOpacity(0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Text(
                    item['year']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 32,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                // Decorative line
                Container(
                  width: 60,
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        accent.withOpacity(0.3),
                        accent.withOpacity(0.8),
                        accent.withOpacity(0.3),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 40),
                // Event text
                Text(
                  item['event']!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey.shade800,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    height: 1.6,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 40),
                // Page indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _getTimelineData(widget.tournament.name).length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: index == _currentPage ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: index == _currentPage
                            ? accent
                            : accent.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------- History text (keeps 4-5 lines) ----------
  String _getHistoryText(String name) {
    switch (name) {
      case "Premier League":
        return "The Premier League was founded in 1992 when England's top-tier clubs broke away from the Football League to capitalize on lucrative television rights deals. This revolutionary move transformed English football forever. The competition quickly became the most-watched and commercially successful league in world football, attracting global superstars and generating billions in revenue.\n\nDominant eras have defined its history: Manchester United's dynasty under Sir Alex Ferguson (1993-2013) brought 13 titles. Arsenal's 'Invincibles' went unbeaten in 2003-04. Chelsea's Roman Abramovich era ushered in unprecedented spending. Manchester City's recent dominance under Pep Guardiola has set new standards. The league has produced legendary moments like Sergio Agüero's 93:20 goal, Leicester City's miraculous 5000-1 title win in 2016, and Liverpool's emotional first championship in 30 years. With intense competition, world-class talent, and passionate fan culture, the Premier League continues to set the benchmark for domestic football excellence.";
      case "La Liga":
        return "La Liga, officially known as Primera División, was founded in 1929 and has become synonymous with technical brilliance and attacking football. Spanish clubs have dominated European competitions for decades, with La Liga teams winning more European trophies than any other league, establishing Spain as the epicenter of continental success.\n\nThe eternal rivalry between Real Madrid and Barcelona—El Clásico—is the most watched club match globally. Real Madrid's galácticos era brought Zidane, Ronaldo, and Beckham to the Bernabéu. Barcelona's golden generation under Guardiola redefined football with tiki-taka, featuring Messi, Xavi, and Iniesta. Atlético Madrid has emerged as a formidable challenger under Diego Simeone.\n\nLegendary moments include Barcelona's incredible comebacks, Real Madrid's historic Champions League three-peat, and countless individual brilliance from icons like Di Stéfano, Cruyff, Maradona, Ronaldinho, Cristiano Ronaldo, and Lionel Messi. La Liga's emphasis on technical skill, tactical sophistication, and flair continues to captivate football purists worldwide.";

      case "Serie A":
        return "Serie A, established in 1898, is Italy's premier football competition and one of the most storied leagues in world football. Known as 'Il Calcio', Italian football has a rich tradition of tactical innovation, defensive mastery, and passionate club cultures that have shaped the global game.\n\nThe 1990s golden era saw Serie A become the world's most prestigious league, attracting the planet's best players: Van Basten, Gullit, Maradona, Platini, Zidane, and Ronaldo all graced Italian pitches. Juventus, AC Milan, and Inter Milan have dominated domestically and in Europe, with Milan's European dominance particularly legendary. Smaller clubs like Napoli, Roma, and Lazio have produced unforgettable moments.\n\nSerie A pioneered defensive tactics like catenaccio while producing artistic maestros like Roberto Baggio, Francesco Totti, and Andrea Pirlo. The passionate tifosi create an electric atmosphere in historic stadiums. Recent investment and tactical evolution under managers like Conte and Allegri have restored Serie A's competitive edge on the European stage.";

      case "Bundesliga":
        return "The Bundesliga, founded in 1963, represents German football's commitment to attacking play, fan culture, and financial sustainability. It has become one of Europe's elite leagues while maintaining unique fan-ownership rules that preserve the sport's community roots and prevent excessive commercialization.\n\nBayern Munich's dominance has been remarkable, winning over 30 titles and establishing themselves as a European giant. Borussia Dortmund's passionate Yellow Wall supporters and attacking football under Klopp created unforgettable moments. Other historic clubs like Werder Bremen, Hamburger SV, and VfB Stuttgart have rich traditions. The league's emphasis on youth development produces world-class German talent.\n\nThe Bundesliga is famous for the highest average attendance in world football, affordable tickets, safe standing sections, and fan-owned clubs. Legendary figures like Franz Beckenbauer, Gerd Müller, Lothar Matthäus, and modern stars like Lewandowski have defined eras. The league's commitment to accessibility and competitive football creates an authentic, vibrant atmosphere unmatched globally.";

      case "Ligue 1":
        return "Ligue 1, established in 1932, is France's top football division and has long been a breeding ground for world-class talent. French football's emphasis on technical development and youth academies has produced more World Cup winners than any other nation, making Ligue 1 a crucial pipeline for global superstars.\n\nHistoric clubs like Saint-Étienne, Marseille, and Lyon have dominated different eras. Marseille's 1993 Champions League victory remains the only by a French club. Lyon's seven consecutive titles (2002-08) established domestic dominance. PSG's Qatari investment has created a modern superpower, attracting Neymar, Mbappé, and Messi to Paris.\n\nThe league has nurtured legends: Platini, Zidane, Henry, Benzema, Griezmann, and Mbappé all developed in French academies. Monaco's title-winning academy graduates and smaller clubs' tactical innovation keep the league competitive. While criticized for PSG's financial dominance, Ligue 1's role in developing the world's best young talent remains unparalleled.";

      case "UEFA Champions League":
        return "The UEFA Champions League, born as the European Cup in 1955, represents the pinnacle of club football. Created to determine Europe's greatest team, it has evolved into the world's most prestigious club competition, where legends are made and historic moments unfold on football's grandest stage.\n\nReal Madrid dominated the early era with five consecutive titles, establishing themselves as European royalty. Liverpool's dominance in the 1970s-80s, AC Milan's golden era, and Barcelona's modern brilliance have defined different generations. The 1992 rebranding introduced the iconic anthem and group stage format, expanding the competition's reach and commercial power.\n\nUnforgettable moments include Liverpool's 'Miracle of Istanbul' comeback from 3-0 down in 2005, Barcelona's remontada against PSG, Real Madrid's three consecutive titles under Zidane, and Manchester United's 1999 treble. The tournament has showcased football's greatest players—Di Stéfano, Cruyff, Maldini, Zidane, Messi, and Ronaldo—in moments of pure brilliance that transcend the sport.";
      case "Europa League":
        return "The UEFA Europa League, originally the UEFA Cup founded in 1971, is Europe's second-tier club competition but has developed its own prestigious identity. Providing a pathway for mid-sized clubs to achieve continental glory, it offers dramatic knockout football and opportunities for teams to upset the established order.\n\nThe competition has seen legendary clubs win multiple titles: Juventus, Inter Milan, Liverpool, and Sevilla (record 7 titles) have all lifted the trophy. The tournament's format rewards consistency and squad depth, often producing surprise champions and breakthrough performances from emerging teams and young players seeking to prove themselves.\n\nRecent reforms have increased the Europa League's prestige, with Champions League dropouts adding star power and the winner earning automatic Champions League qualification. Memorable moments include Sevilla's dynasty, Fulham's incredible run in 2010, and dramatic finals like Sevilla's 3-2 victory over Liverpool. The competition celebrates football's diversity, giving clubs from smaller leagues their moment in the European spotlight.";

      case "Conference League":
        return "The UEFA Europa Conference League, inaugurated in 2021, represents UEFA's newest club competition and most inclusive continental tournament. Designed to give clubs from smaller European nations more opportunities for European football, it has quickly established itself as a beloved competition offering dreams of continental glory to teams rarely in the spotlight.\n\nThe inaugural 2021-22 season saw AS Roma, managed by Jos� Mourinho, lift the first trophy in a dramatic final against Feyenoord, bringing European success to the passionate Roman fans. West Ham United's 2022-23 run to the final captured hearts, while Olympiacos's 2023-24 journey proved the competition's unpredictability and opportunity for historic clubs from smaller leagues.\n\nThe Conference League has delivered passionate atmospheres, unexpected heroes, and memorable upsets. Teams from Greece, Czech Republic, Netherlands, and beyond have showcased their quality on a European stage previously inaccessible. While some criticize the competition's addition, it has proven wildly popular among fans of smaller clubs, offering midweek European nights and continental adventures that create lifelong memories for communities across the continent.";

      case "FIFA World Cup":
        return "The FIFA World Cup, first held in 1930 in Uruguay, is the greatest sporting event on Earth. Held every four years, it brings together nations from every continent in a month-long festival of football, passion, and national pride. No other sporting competition commands such global attention, uniting billions across cultures and borders.\n\nLegendary moments have defined World Cup history: Pel�'s emergence at 17 in 1958, Maradona's 'Hand of God' and 'Goal of the Century' in 1986, Zinedine Zidane's headbutt in 2006, and Lionel Messi finally lifting the trophy in 2022. Five-time champions Brazil have become synonymous with beautiful football, while Germany, Italy, Argentina, France, Uruguay, England, and Spain have all tasted glory.\n\nThe tournament has witnessed incredible drama: West Germany's 1954 'Miracle of Bern', England's controversial 1966 victory, Italy's 1982 redemption, France's 1998 home triumph, Spain's tiki-taka dominance in 2010, and Germany's 7-1 demolition of Brazil in 2014. The World Cup transcends sport, creating moments of pure joy, heartbreak, and national identity that define generations and unite humanity through the beautiful game.";

      case "UEFA Euro":
        return "The UEFA European Championship, known as the Euros, began in 1960 and has grown to rival the World Cup in quality and drama. Held every four years, it showcases Europe's footballing excellence and produces tournaments of incredible tactical sophistication and competitive intensity among the continent's elite nations.\n\nSpain's dominance (2008-2012) saw them win three consecutive major tournaments with their revolutionary tiki-taka style, featuring Xavi, Iniesta, and Villa. Germany's efficiency, France's flair, Italy's resilience, and the Netherlands' total football have all produced memorable campaigns. Surprise winners like Denmark (1992) and Greece (2004) prove that passion and tactical discipline can overcome star power.\n\nUnforgettable moments include Marco van Basten's impossible volley in 1988, Gianluigi Buffon's heroics, Cristiano Ronaldo's leadership, and Italy's penalty shootout victory in 2021 at Wembley. Euro 2020's continent-wide format celebrated unity across Europe. The tournament's knockout stages consistently deliver edge-of-seat drama, with each match carrying the weight of national pride and continental supremacy.";

      case "Copa Am�rica":
        return "Copa Am�rica, founded in 1916, is the world's oldest continental football championship and South America's premier international tournament. Steeped in passion, history, and intense rivalries, it showcases the continent's unique footballing culture�technical brilliance, competitive fire, and emotional intensity that defines South American football identity.\n\nArgentina and Uruguay have dominated historically, with 15 and 15 titles respectively, while Brazil's 9 championships and Chile's recent golden generation have added to the rich tapestry. The tournament has witnessed legends: Pel�, Maradona, Rom�rio, Ronaldinho, Messi, and countless others have graced its pitches. Classic rivalries�Argentina vs Brazil, Uruguay vs Argentina�produce matches of unmatched intensity.\n\nThe 2021 tournament proved especially emotional as Lionel Messi finally captured his first major international trophy with Argentina at the Maracan�, defeating Brazil. Copa Am�rica has expanded to occasionally include guest nations from CONCACAF, adding variety while maintaining its authentic South American character. The tournament celebrates the continent's football heritage: skill, passion, tactical innovation, and the unbreakable bond between nations and their football identity.";

      case "AFCON":
        return "The Africa Cup of Nations (AFCON), established in 1957, is Africa's premier international football championship and one of the continent's most significant sporting events. What began with just three nations has grown into a 24-team tournament showcasing African football's explosive growth, exceptional talent, and vibrant cultures from across the continent.\n\nEgypt leads with 7 titles, while Cameroon, Ghana, Nigeria, and Ivory Coast have all experienced golden eras. The tournament has launched legends: Samuel Eto'o, Didier Drogba, Jay-Jay Okocha, George Weah, and Mohamed Salah became global stars while representing their nations at AFCON. The passionate fan culture, colorful celebrations, and emotional connections create an atmosphere unmatched in world football.\n\nAFCON has delivered incredible drama: Zambia's emotional 2012 victory near the site of their 1993 air disaster, Ivory Coast's 2015 triumph after years of near-misses, and Senegal's breakthrough 2022 victory. The tournament celebrates African football's unique identity: athleticism, technical skill, tactical evolution, and the deep pride nations take in continental success. AFCON continues growing in prestige, showcasing Africa's rising football prominence on the global stage.";

      case "Asian Cup":
        return "The AFC Asian Cup, founded in 1956, is Asia's premier international football tournament and the second-oldest continental championship after Copa Am�rica. As Asian football has experienced remarkable growth and development, the tournament has evolved from a small regional competition to a major global event featuring 24 nations from the world's most populous continent.\n\nJapan leads with 4 titles, showcasing their technical excellence and organizational prowess. Saudi Arabia's dominance in the 1980s-90s, Australia's impact since joining in 2007, and Qatar's recent emergence have defined different eras. South Korea, Iran, and Iraq have all experienced memorable triumphs, with Iraq's 2007 victory during wartime particularly emotional and inspirational.\n\nThe Asian Cup represents the continent's diversity: from the technical precision of East Asian teams to the physicality of West Asian sides and the emerging talent from Southeast Asia. Star players like Son Heung-min, Ali Daei, and countless others have elevated Asian football's global profile. The tournament continues to grow in quality and significance, reflecting Asia's economic rise and football's expanding role in connecting the continent's diverse cultures and passionate football communities.";
      default:
        return "This tournament carries a rich history filled with rivalries, legends, and unforgettable moments. Over time, it has grown into an important part of global football culture.";
    }
  }

  // ---------- Timeline data (5 lines per tournament) ----------
  List<Map<String, String>> _getTimelineData(String tournamentName) {
    switch (tournamentName) {
      case "Premier League":
        return [
          {"year": "1992", "event": "Premier League founded."},
          {"year": "1999", "event": "Manchester United win the treble."},
          {
            "year": "2004",
            "event": "Arsenal completes the Invincibles season."
          },
          {"year": "2012", "event": "Aguero’s iconic 93:20 title goal."},
          {"year": "2020", "event": "Liverpool ends 30-year title wait."},
        ];
      case "UEFA Champions League":
        return [
          {"year": "1955", "event": "European Cup created."},
          {"year": "1992", "event": "Rebranded as Champions League."},
          {"year": "2009", "event": "Barcelona wins historic sextuple."},
          {"year": "2014", "event": "Real Madrid wins La Décima."},
          {"year": "2017", "event": "Back-to-back champions: Real Madrid."},
        ];
      case "FIFA World Cup":
        return [
          {"year": "1930", "event": "First World Cup hosted by Uruguay."},
          {"year": "1958", "event": "Pelé stuns the world at 17."},
          {"year": "1986", "event": "Maradona's legendary tournament."},
          {"year": "2010", "event": "Spain wins their first World Cup."},
          {
            "year": "2022",
            "event": "Messi completes his legacy with Argentina."
          },
        ];
      default:
        return [
          {"year": "Start", "event": "Tournament founded."},
          {"year": "Growth", "event": "Expanded and gained popularity."},
          {"year": "Modern", "event": "Highly competitive era begins."},
          {"year": "Recent", "event": "Modern champions and major moments."},
          {"year": "Today", "event": "Continues to shape football culture."},
        ];
    }
  }
}

/// Small helper widget for smooth translate animations (used above)
class AnimatedTransform extends StatefulWidget {
  final Widget child;
  final double translateY;
  final Duration duration;

  /// If [translateY] is the amount of vertical offset when hidden.
  const AnimatedTransform({
    super.key,
    required this.child,
    this.translateY = 0,
    required this.duration,
  });

  @override
  State<AnimatedTransform> createState() => _AnimatedTransformState();
}

class _AnimatedTransformState extends State<AnimatedTransform>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    // start visible by default (we rely on rebuild & played durations)
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // We ignore dynamic toggling here because parent changes opacity & rebuilds.
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        final dy = (1 - _anim.value) * widget.translateY;
        return Transform.translate(offset: Offset(0, dy), child: child);
      },
      child: widget.child,
    );
  }
}
