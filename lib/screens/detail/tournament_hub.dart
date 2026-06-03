import 'package:flutter/material.dart';
import '../../features/tournament/domain/entities/tournament.dart';
import '../season/seasondetailscreen.dart';
import '../../core/widgets/network_or_asset_image.dart';
import '../../core/theme/tournament_colors.dart';
import '../history/history_page.dart';
import '../statistics/statistics_page.dart';

class TournamentHubScreen extends StatelessWidget {
  final Tournament tournament;

  const TournamentHubScreen({Key? key, required this.tournament})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gradientColors = TournamentColors.getSplashGradient(tournament.name);
    final options = [
      {
        "icon": Icons.calendar_month,
        "title": "View Seasons",
        "subtitle": "Explore past tournaments"
      },
      {
        "icon": Icons.history,
        "title": "History",
        "subtitle": "How it all began"
      },
      {
        "icon": Icons.stacked_bar_chart,
        "title": "Statistics",
        "subtitle": "Interesting facts & data"
      },
    ];

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                gradientColors.first.withOpacity(0.95),
                gradientColors.last.withOpacity(0.9)
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: gradientColors.first.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: AppBar(
            title: Text(tournament.name,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.white)),
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      body: Container(
        // Plain white background, no gradient
        color: Colors.white,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          itemCount: options.length,
          itemBuilder: (context, index) {
            final opt = options[index];
            // No gradient: use white cards with dynamic accent for content
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: GestureDetector(
                onTap: () {
                  switch (opt["title"]) {
                    case "View Seasons":
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => _SeasonsListPage(
                            tournament: tournament,
                            gradientColors: gradientColors,
                          ),
                        ),
                      );
                      break;
                    case "History":
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                HistoryPage(tournament: tournament)),
                      );
                      break;
                    case "Statistics":
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                StatisticsPage(tournament: tournament)),
                      );
                      break;
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        gradientColors.first.withOpacity(0.85),
                        gradientColors.last.withOpacity(0.8)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: gradientColors.first.withOpacity(0.25),
                        blurRadius: 12,
                        spreadRadius: 1,
                        offset: const Offset(0, 6),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 16),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(opt["icon"] as IconData,
                          color: Colors.white, size: 26),
                    ),
                    title: Text(
                      opt["title"] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        letterSpacing: 0.3,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        opt["subtitle"] as String,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.arrow_forward_ios,
                          color: Colors.white, size: 16),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SeasonsListPage extends StatelessWidget {
  final Tournament tournament;
  final List<Color> gradientColors;

  const _SeasonsListPage(
      {Key? key, required this.tournament, required this.gradientColors})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                gradientColors.first.withOpacity(0.95),
                gradientColors.last.withOpacity(0.9)
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: gradientColors.first.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: AppBar(
            title: const Text("Seasons",
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                    color: Colors.white)),
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      body: Container(
        // Plain white background, no gradient
        color: Colors.white,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          itemCount: tournament.years.length,
          itemBuilder: (context, index) {
            final year = tournament.years[index];
            final championLogo = index < tournament.champions.length
                ? tournament.champions[index]
                : null;
            return Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SeasonDetailScreen(
                        tournamentName: tournament.name,
                        year: year,
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 90,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        gradientColors.first.withOpacity(0.85),
                        gradientColors.last.withOpacity(0.8)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: gradientColors.first.withOpacity(0.25),
                        blurRadius: 12,
                        spreadRadius: 1,
                        offset: const Offset(0, 6),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        year.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 22,
                          letterSpacing: 0.5,
                        ),
                      ),
                      if (championLogo != null)
                        Container(
                          height: 62,
                          width: 62,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            // Dark semi-transparent holder for visibility on gradient
                            color: Colors.black.withOpacity(0.22),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.25),
                              width: 1.2,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: NetworkOrAssetImage(
                              remoteUrl: '',
                              assetPath: championLogo,
                              fit: BoxFit.contain,
                              placeholder: const Center(
                                child: Icon(Icons.shield,
                                    color: Colors.white, size: 28),
                              ),
                            ),
                          ),
                        )
                      else
                        const SizedBox(width: 62),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
