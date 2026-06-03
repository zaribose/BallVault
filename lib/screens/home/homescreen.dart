import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../detail/detailscreen.dart';
import '../../widgets/network_or_asset_image.dart';
import '../../core/di/injection_container.dart' as di;
import '../../features/tournament/domain/entities/tournament.dart';
import '../../features/tournament/presentation/bloc/tournament_bloc.dart';
import '../../features/tournament/presentation/bloc/tournament_event.dart';
import '../../features/tournament/presentation/bloc/tournament_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          di.sl<TournamentBloc>()..add(const LoadAllTournamentsEvent()),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: const Color(0xFFF7F8FA),
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(115),
            child: AppBar(
              automaticallyImplyLeading: false,
              elevation: 6,
              backgroundColor: Colors.transparent,
              flexibleSpace: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF0A2E57),
                      Color(0xFF0D4C8C),
                    ],
                  ),
                ),
              ),
              centerTitle: true,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  NetworkOrAssetImage(
                    remoteUrl: null,
                    assetPath: 'assets/ballvaultlogo.png',
                    height: 28,
                    fit: BoxFit.contain,
                    placeholder: const Icon(Icons.sports_soccer,
                        color: Colors.white, size: 26),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "BallVault",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 22,
                      letterSpacing: 1.1,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              bottom: const TabBar(
                labelColor: Color(0xFFFFD700),
                unselectedLabelColor: Color(0xFFE0E0E0),
                indicatorColor: Color(0xFFFFD700),
                indicatorWeight: 3,
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  letterSpacing: 0.5,
                ),
                tabs: [
                  Tab(text: "Club Football"),
                  Tab(text: "International Football"),
                ],
              ),
            ),
          ),
          body: BlocBuilder<TournamentBloc, TournamentState>(
            builder: (context, state) {
              if (state is TournamentLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF0D4C8C),
                  ),
                );
              }

              if (state is TournamentError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 60,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        style: const TextStyle(color: Colors.red, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () {
                          context
                              .read<TournamentBloc>()
                              .add(const LoadAllTournamentsEvent());
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D4C8C),
                        ),
                      ),
                    ],
                  ),
                );
              }

              if (state is TournamentEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.sports_soccer,
                        color: Colors.grey,
                        size: 60,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ],
                  ),
                );
              }

              if (state is TournamentLoaded) {
                final clubTournaments =
                    state.tournaments.where((t) => t.type == 'club').toList();
                final internationalTournaments = state.tournaments
                    .where((t) => t.type == 'international')
                    .toList();

                return TabBarView(
                  children: [
                    buildFootballTab(context, clubTournaments),
                    buildFootballTab(context, internationalTournaments),
                  ],
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  Widget buildFootballTab(BuildContext context, List<Tournament> leagues) {
    final filteredLeagues = leagues.where((t) {
      final name = t.name.toLowerCase();
      return name.contains(_searchQuery);
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: "Search leagues or tournaments...",
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Icon(Icons.search, color: Colors.grey, size: 22),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 20),
          filteredLeagues.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40.0),
                    child: Text(
                      "No tournaments found",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ),
                )
              : GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: filteredLeagues.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    final t = filteredLeagues[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DetailScreen(tournamentName: t.name),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: NetworkOrAssetImage(
                            remoteUrl: null,
                            assetPath: t.logoPath,
                            height: 55,
                            fit: BoxFit.contain,
                            placeholder: const Icon(Icons.sports_soccer,
                                size: 55, color: Colors.grey),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }
}
