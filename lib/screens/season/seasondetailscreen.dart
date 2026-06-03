// lib/screens/season/seasondetailscreen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../players/playerstats.dart';
import '../../widgets/network_or_asset_image.dart';
import '../fixtures/fixtures.dart';
import '../../theme/app_theme.dart';
import '../../core/theme/tournament_colors.dart';
import '../../core/di/injection_container.dart' as di;
import '../../features/season/presentation/bloc/season_bloc.dart';
import '../../features/season/presentation/bloc/season_event.dart';
import '../../features/season/presentation/bloc/season_state.dart';

/// Placeholder screen for Final Match Details
class FinalMatchDetailScreen extends StatelessWidget {
  const FinalMatchDetailScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text("Final Match Details")),
        body: const Center(child: Text("Final Match Details Screen")),
      );
}

/// Main Season Detail Screen with Bloc Integration
class SeasonDetailScreen extends StatelessWidget {
  final String tournamentName;
  final int year;

  const SeasonDetailScreen({
    super.key,
    required this.tournamentName,
    required this.year,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<SeasonBloc>()
        ..add(LoadCompleteSeasonEvent(
          tournamentName: tournamentName,
          year: year,
        )),
      child: BlocBuilder<SeasonBloc, SeasonState>(
        builder: (context, state) {
          if (state is SeasonLoading) {
            return Scaffold(
              backgroundColor: const Color(0xFF0A0E21),
              appBar: AppBar(
                backgroundColor: const Color(0xFF0A0E21),
                elevation: 0,
                title: Text('$tournamentName $year'),
              ),
              body: const Center(
                child: CircularProgressIndicator(color: Colors.amberAccent),
              ),
            );
          }

          if (state is SeasonError) {
            return Scaffold(
              backgroundColor: const Color(0xFF0A0E21),
              appBar: AppBar(
                backgroundColor: const Color(0xFF0A0E21),
                elevation: 0,
                title: Text('$tournamentName $year'),
              ),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        color: Colors.red, size: 60),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        state.message,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<SeasonBloc>().add(LoadCompleteSeasonEvent(
                              tournamentName: tournamentName,
                              year: year,
                            ));
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amberAccent,
                        foregroundColor: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is CompleteSeasonLoaded) {
            // Convert to old MatchFixture format for presentation
            final seasonDetails = state.seasonDetails;

            final oldFixtures = state.fixtures
                .map((f) => OldMatchFixture(
                      round: f.stage ?? 'Unknown',
                      homeTeam: f.homeTeam,
                      awayTeam: f.awayTeam,
                      score: f.scoreDisplay,
                      date: f.date ?? 'TBD',
                      stadium: f.location ?? 'TBD',
                    ))
                .toList();

            return _SeasonDetailView(
              tournamentName: tournamentName,
              season: year.toString(),
              championName: seasonDetails.winnerName,
              championLogo: seasonDetails.winnerLogo ??
                  _SeasonDetailView._getTeamLogoFromName(
                      seasonDetails.winnerName),
              finalLocation:
                  seasonDetails.stadiumName ?? seasonDetails.host ?? 'Unknown',
              finalStadiumImage:
                  seasonDetails.stadium ?? 'assets/wembley_stadium.jpg',
              matchBallImage: seasonDetails.ball ?? 'assets/ballvaultlogo.png',
              matchBallName:
                  seasonDetails.ballName ?? 'Official Match Ball $year',
              hostCountry: seasonDetails.host ?? 'Various',
              topScorer: state.topScorers.isNotEmpty
                  ? '${state.topScorers.first.name} (${state.topScorers.first.value})'
                  : '',
              topAssister: state.topAssists.isNotEmpty
                  ? '${state.topAssists.first.name} (${state.topAssists.first.value})'
                  : '',
              playerOfTournament: '',
              fixtures: oldFixtures,
              finalMatchTeams: '',
              finalScore: '',
              celebrationImage: seasonDetails.celebrationImage,
              celebrationRemote: null,
              championRemote: null,
              finalStadiumRemote: null,
              matchBallRemote: null,
            );
          }

          return Scaffold(
            backgroundColor: const Color(0xFF0A0E21),
            appBar: AppBar(
              backgroundColor: const Color(0xFF0A0E21),
              elevation: 0,
              title: Text('$tournamentName $year'),
            ),
            body: const Center(
              child: CircularProgressIndicator(color: Colors.amberAccent),
            ),
          );
        },
      ),
    );
  }
}

/// Old MatchFixture format for backward compatibility
class OldMatchFixture {
  final String round;
  final String homeTeam;
  final String awayTeam;
  final String score;
  final String date;
  final String stadium;
  final String? homeTeamLogo; // Optional team logo path
  final String? awayTeamLogo; // Optional team logo path
  final String? matchLeg; // First Leg / Second Leg
  final String? time; // Match time
  final String? matchStatus; // FT / AET / PEN
  final String? aggregate; // Aggregate score for knockout
  final String? winnerTeam; // Winner for knockout advancement

  OldMatchFixture({
    required this.round,
    required this.homeTeam,
    required this.awayTeam,
    required this.score,
    required this.date,
    required this.stadium,
    this.homeTeamLogo,
    this.awayTeamLogo,
    this.matchLeg,
    this.time,
    this.matchStatus,
    this.aggregate,
    this.winnerTeam,
  });
}

/// Internal presentation widget (refactored from original SeasonDetailScreen)
class _SeasonDetailView extends StatelessWidget {
  final String tournamentName;
  final String season;
  final String championName;
  final String championLogo;
  final String finalLocation;
  final String finalStadiumImage;
  final String matchBallImage;
  final String matchBallName;
  final String hostCountry;
  final String topScorer;
  final String topAssister;
  final String playerOfTournament;
  final List<OldMatchFixture> fixtures;
  final String finalMatchTeams;
  final String finalScore;
  // Optional explicit celebration/banner image (preferred over auto-mapping)
  final String? celebrationImage;
  // Optional remote URLs (hosted) for key images — when provided the UI will
  // try these before falling back to the local assets.
  final String? celebrationRemote;
  final String? championRemote;
  final String? finalStadiumRemote;
  final String? matchBallRemote;

  const _SeasonDetailView({
    Key? key,
    required this.tournamentName,
    required this.season,
    required this.championName,
    required this.championLogo,
    required this.finalLocation,
    required this.finalStadiumImage,
    required this.matchBallImage,
    required this.matchBallName,
    required this.hostCountry,
    required this.topScorer,
    required this.topAssister,
    required this.playerOfTournament,
    required this.fixtures,
    required this.finalMatchTeams,
    required this.finalScore,
    this.celebrationImage,
    this.celebrationRemote,
    this.championRemote,
    this.finalStadiumRemote,
    this.matchBallRemote,
  }) : super(key: key);

  /// Helper function to derive team logo from winner name
  static String _getTeamLogoFromName(String winnerName) {
    final name = winnerName.toLowerCase().trim();

    // Club teams
    if (name.contains('liverpool')) return 'assets/liverpool.png';
    if (name.contains('manchester city') || name.contains('man city'))
      return 'assets/mancity.png';
    if (name.contains('manchester united') || name.contains('man united'))
      return 'assets/manutd.png';
    if (name.contains('chelsea')) return 'assets/chelsea.png';
    if (name.contains('arsenal')) return 'assets/arsenal.png';
    if (name.contains('tottenham') || name.contains('spurs'))
      return 'assets/tottenham.png';
    if (name.contains('real madrid')) return 'assets/realmadrid.png';
    if (name.contains('barcelona') || name.contains('barça'))
      return 'assets/barcelona.png';
    if (name.contains('atletico') || name.contains('atlético'))
      return 'assets/atletico.png';
    if (name.contains('bayern')) return 'assets/bayern.png';
    if (name.contains('bayer leverkusen') || name.contains('leverkusen'))
      return 'assets/bayerleverkusen.png';
    if (name.contains('borussia dortmund') || name.contains('dortmund'))
      return 'assets/dortmund.png';
    if (name.contains('juventus') || name.contains('juve'))
      return 'assets/juventus.png';
    if (name.contains('ac milan') || name.contains('milan'))
      return 'assets/acmilan.png';
    if (name.contains('inter')) return 'assets/inter.png';
    if (name.contains('psg') || name.contains('paris')) return 'assets/psg.png';
    if (name.contains('monaco')) return 'assets/monaco.png';
    if (name.contains('marseille')) return 'assets/marseille.png';
    if (name.contains('lyon')) return 'assets/lyon.png';
    if (name.contains('lille')) return 'assets/lille.png';
    if (name.contains('ajax')) return 'assets/ajax.png';
    if (name.contains('benfica')) return 'assets/benfica.png';
    if (name.contains('porto')) return 'assets/porto.png';
    if (name.contains('sevilla')) return 'assets/sevilla.png';
    if (name.contains('atalanta')) return 'assets/atlanta.png';
    if (name.contains('roma')) return 'assets/roma.png';
    if (name.contains('napoli')) return 'assets/napoli.png';
    if (name.contains('lazio')) return 'assets/lazio.png';
    if (name.contains('fiorentina')) return 'assets/fiorentina.png';
    if (name.contains('west ham')) return 'assets/westham.png';
    if (name.contains('villarreal')) return 'assets/villarreal.png';
    if (name.contains('eintracht')) return 'assets/eintracht.png';
    if (name.contains('olympiacos')) return 'assets/olympiacos.png';

    // National teams
    if (name.contains('argentina')) return 'assets/argentina.png';
    if (name.contains('brazil')) return 'assets/brazil.png';
    if (name.contains('france')) return 'assets/france.png';
    if (name.contains('germany')) return 'assets/germany.png';
    if (name.contains('spain')) return 'assets/spain.png';
    if (name.contains('england')) return 'assets/england.png';
    if (name.contains('italy')) return 'assets/italy.png';
    if (name.contains('portugal')) return 'assets/portugal.png';
    if (name.contains('netherlands') || name.contains('holland'))
      return 'assets/netherlands.png';
    if (name.contains('uruguay')) return 'assets/uruguay.png';
    if (name.contains('croatia')) return 'assets/croatia.png';
    if (name.contains('belgium')) return 'assets/belgium.png';
    if (name.contains('morocco')) return 'assets/morocco.png';
    if (name.contains('senegal')) return 'assets/senegal.png';
    if (name.contains('algeria')) return 'assets/algeria.png';
    if (name.contains('egypt')) return 'assets/egypt.png';
    if (name.contains('cameroon')) return 'assets/cameroon.png';
    if (name.contains('nigeria')) return 'assets/nigeria.png';
    if (name.contains('ivory coast') || name.contains("côte d'ivoire"))
      return 'assets/ivorycoast.png';
    if (name.contains('ghana')) return 'assets/ghana.png';
    if (name.contains('japan')) return 'assets/japan.png';
    if (name.contains('south korea') || name.contains('korea'))
      return 'assets/southkorea.png';
    if (name.contains('australia')) return 'assets/australia.png';
    if (name.contains('iran')) return 'assets/iran.png';
    if (name.contains('saudi arabia')) return 'assets/saudiarabia.png';
    if (name.contains('qatar')) return 'assets/qatar.png';
    if (name.contains('mexico')) return 'assets/mexico.png';
    if (name.contains('usa') || name.contains('united states'))
      return 'assets/usa.png';
    if (name.contains('chile')) return 'assets/chile.png';
    if (name.contains('colombia')) return 'assets/colombia.png';
    if (name.contains('poland')) return 'assets/poland.png';
    if (name.contains('denmark')) return 'assets/denmark.png';
    if (name.contains('sweden')) return 'assets/sweden.png';
    if (name.contains('switzerland')) return 'assets/switzerland.png';
    if (name.contains('austria')) return 'assets/austria.png';
    if (name.contains('czech')) return 'assets/czechrepublic.png';
    if (name.contains('greece')) return 'assets/greece.png';
    if (name.contains('turkey')) return 'assets/turkey.png';
    if (name.contains('serbia')) return 'assets/serbia.png';
    if (name.contains('ukraine')) return 'assets/ukraine.png';
    if (name.contains('russia')) return 'assets/russia.png';

    // Default fallback
    return 'assets/default_team.png';
  }

  /// Celebration image selector
  String getCelebrationImage() {
    final n = championName.toLowerCase();
    if (n.contains("psg") || n.contains("paris")) {
      return "assets/celebrations/psg2025.jpg";
    } else if (n.contains("real")) {
      return "assets/celebrations/realmadrid.jpg";
    } else if (n.contains("manchester city") || n.contains("mancity")) {
      return "assets/celebrations/mancity.jpg";
    } else if (n.contains("chelsea")) {
      return "assets/celebrations/chelsea.jpg";
    } else if (n.contains("barcelona") || n.contains("barca")) {
      return "assets/celebrations/barca.jpg";
    } else if (n.contains("bayern")) {
      return "assets/celebrations/bayern.jpg";
    } else if (n.contains("liverpool")) {
      return "assets/celebrations/liverpool.jpg";
    } else if (n.contains("inter")) {
      return "assets/celebrations/inter.jpg";
    } else {
      return "assets/celebrations/default.jpg";
    }
  }

  /// Accent color by tournament
  Color getAccentColor() {
    return TournamentColors.getPrimaryColorFromGradient(tournamentName);
  }

  /// Safe image widget
  Widget _assetImage(String path,
      {String? remoteUrl,
      BoxFit fit = BoxFit.cover,
      double? height,
      double borderRadius = 10}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: NetworkOrAssetImage(
        remoteUrl: remoteUrl,
        assetPath: path,
        fit: fit,
        height: height,
        width: double.infinity,
        placeholder: Container(
          height: height ?? 180,
          decoration: BoxDecoration(
            color: const Color(0xFF222222),
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Center(
            child: Text(
              "Image not found",
              style: TextStyle(color: getAccentColor().withOpacity(0.8)),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = getAccentColor();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor:
            TournamentColors.getPrimaryColorFromGradient(tournamentName),
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(
          "$season Champions",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: AppTheme.backgroundWhiteAccent(tournamentName),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Celebration Banner with better design
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color:
                          AppTheme.accentFor(tournamentName).withOpacity(0.25),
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
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      _assetImage(
                          celebrationImage != null &&
                                  celebrationImage!.isNotEmpty
                              ? celebrationImage!
                              : getCelebrationImage(),
                          remoteUrl: celebrationRemote,
                          fit: BoxFit.cover,
                          height: 220,
                          borderRadius: 20),
                      // Gradient overlay for text readability
                      Container(
                        height: 220,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.7),
                            ],
                            stops: const [0.5, 1.0],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 20,
                        right: 20,
                        child: Text(
                          championName,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 12,
                                color: Colors.black87,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// Final Match Summary
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const FinalMatchDetailScreen()));
                },
                child: _infoCard(
                  accent: accent,
                  title: "Champions",
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 34,
                            backgroundColor: Colors.black,
                            child: ClipOval(
                              child: SizedBox(
                                height: 68,
                                width: 68,
                                child: NetworkOrAssetImage(
                                  remoteUrl: championRemote,
                                  assetPath: championLogo,
                                  fit: BoxFit.contain,
                                  placeholder: const Icon(Icons.shield,
                                      color: Colors.white54),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${championName.toUpperCase()} ",
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 16),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                                const SizedBox(height: 6),
                                Text(finalMatchTeams,
                                    style: const TextStyle(
                                        color: Colors.white70,
                                        fontStyle: FontStyle.italic),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Column(
                            children: [
                              Text(finalScore,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20)),
                              const SizedBox(height: 4),
                              Icon(Icons.arrow_forward_ios,
                                  size: 14, color: accent),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text("Host: $hostCountry",
                          style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ),

              /// Final Venue (fixed image)
              _infoCard(
                accent: accent,
                title: "Final Venue",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: _assetImage(finalStadiumImage,
                          remoteUrl: finalStadiumRemote, fit: BoxFit.cover),
                    ),
                    const SizedBox(height: 10),
                    Text("Location: $finalLocation",
                        style: const TextStyle(color: Colors.white)),
                  ],
                ),
              ),

              /// Player Stats Navigation (✅ Fixed)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlayerStatsDetailScreen(
                        tournamentName: tournamentName,
                        accentColor:
                            TournamentColors.getPrimaryColorFromGradient(
                                tournamentName),
                        seasonDetails: {
                          'goals': [
                            {
                              'name': topScorer,
                              'team': championName,
                              'image': 'assets/placeholder.png',
                              'value': 10,
                            },
                          ],
                          'assists': [
                            {
                              'name': topAssister,
                              'team': 'N/A',
                              'image': 'assets/placeholder.png',
                              'value': 8,
                            },
                          ],
                          'potm': [
                            {
                              'name': playerOfTournament,
                              'team': 'N/A',
                              'image': 'assets/placeholder.png',
                              'value': 3,
                            },
                          ],
                          'clean sheets': [
                            {
                              'name': 'Goalkeeper Example',
                              'team': championName,
                              'image': 'assets/placeholder.png',
                              'value': 5,
                            },
                          ],
                        },
                      ),
                    ),
                  );
                },
                child: _minimalCallToActionCard(
                  accent: accent,
                  title: "View Key Player Stats",
                  subtitle: "Top scorers and assists",
                  icon: Icons.sports_score_rounded,
                  gradientColors: [accent.withOpacity(0.95), Colors.black87],
                ),
              ),

              /// Match Ball Card
              _dynamicMatchBallCard(accent),

              /// Fixtures Preview
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => FullFixturesScreen(
                                fixtures: fixtures,
                                tournamentName: tournamentName,
                                accentColor: TournamentColors
                                    .getPrimaryColorFromGradient(
                                        tournamentName),
                              )));
                },
                child: _infoCard(
                  accent: accent,
                  title: "Tournament Fixtures",
                  child: const Text(
                    "Tournament Fixtures",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  /// Info Card Reusable Widget with improved design
  Widget _infoCard(
      {required Color accent, required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(0.15),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(title.toUpperCase(),
                    style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        letterSpacing: 1.2),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  /// Gradient CTA Card with improved design
  Widget _minimalCallToActionCard({
    required Color accent,
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> gradientColors,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withOpacity(0.4),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 26, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            letterSpacing: 0.3),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.9), fontSize: 13),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2),
                  ]),
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.arrow_forward_ios,
                  size: 14, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  /// Dynamic Match Ball Display
  Widget _dynamicMatchBallCard(Color accent) {
    return Container(
      width: double.infinity,
      height: 280,
      margin: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF101010),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withOpacity(0.35), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(0.25),
            blurRadius: 18,
            spreadRadius: 2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // ⚽ Full image cover — no empty space
            Positioned.fill(
              child: NetworkOrAssetImage(
                remoteUrl: matchBallRemote,
                assetPath: matchBallImage,
                fit: BoxFit.cover,
                placeholder: Container(
                  color: Colors.black,
                  alignment: Alignment.center,
                  child: Icon(Icons.sports_soccer,
                      size: 70, color: Colors.white24),
                ),
              ),
            ),

            // ✨ Soft radial glow for depth
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.5),
                    ],
                    radius: 1.2,
                    center: Alignment.center,
                  ),
                ),
              ),
            ),

            // 🟡 Left-side gradient for text readability
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      const Color(0xFF121212).withOpacity(0.9),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.5],
                  ),
                ),
              ),
            ),

            // 📝 Left-aligned text section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "OFFICIAL MATCH BALL",
                    style: TextStyle(
                      color: accent.withOpacity(0.95),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    matchBallName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22, // slightly smaller than before
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
