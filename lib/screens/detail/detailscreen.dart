import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'tournament_hub.dart';
import '../../widgets/network_or_asset_image.dart';
import '../../core/theme/tournament_colors.dart';
import '../../core/di/injection_container.dart' as di;
import '../../features/tournament/presentation/bloc/tournament_bloc.dart';
import '../../features/tournament/presentation/bloc/tournament_event.dart';
import '../../features/tournament/presentation/bloc/tournament_state.dart';

// splash should use original tournament gradient

class DetailScreen extends StatefulWidget {
  final String tournamentName;

  const DetailScreen({super.key, required this.tournamentName});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with SingleTickerProviderStateMixin {
  bool showContent = false;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => showContent = true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<TournamentBloc>()
        ..add(GetTournamentByNameEvent(widget.tournamentName)),
      child: BlocBuilder<TournamentBloc, TournamentState>(
        builder: (context, state) {
          if (state is TournamentLoading) {
            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: TournamentColors.getSplashGradient(
                        widget.tournamentName),
                  ),
                ),
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            );
          }

          if (state is TournamentError) {
            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: TournamentColors.getSplashGradient(
                        widget.tournamentName),
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline,
                          color: Colors.white, size: 60),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Go Back'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          if (state is SingleTournamentLoaded) {
            final t = state.tournament;

            // Determine if the logo should be white (PL & UCL)
            final bool colorFilterWhite = (t.name == "Premier League" ||
                t.name == "UEFA Champions League");

            return Scaffold(
              body: Stack(
                children: [
                  // Background gradient (original tournament-based)
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: TournamentColors.getSplashGradient(t.name),
                      ),
                    ),
                  ),

                  // Splash logo
                  AnimatedOpacity(
                    opacity: showContent ? 0 : 1,
                    duration: const Duration(milliseconds: 400),
                    child: Center(
                      child: ColorFiltered(
                        colorFilter: colorFilterWhite
                            ? const ColorFilter.mode(
                                Colors.white, BlendMode.srcIn)
                            : const ColorFilter.mode(
                                Colors.transparent, BlendMode.dst),
                        child: NetworkOrAssetImage(
                          remoteUrl: null, // No remote URL for now
                          assetPath: t.logoPath,
                          height: 220,
                          fit: BoxFit.contain,
                          placeholder: const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ),

                  // Tournament Hub (after splash)
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                    top: showContent ? 0 : MediaQuery.of(context).size.height,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: TournamentHubScreen(tournament: t),
                  ),
                ],
              ),
            );
          }

          // Default case
          return Scaffold(
            body: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors:
                      TournamentColors.getSplashGradient(widget.tournamentName),
                ),
              ),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}
