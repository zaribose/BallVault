/// Examples of how to use the Service Locator (GetIt) in your app
///
/// This file demonstrates various patterns for accessing dependencies
/// in different parts of your Flutter app.
library;

import 'package:flutter/material.dart';
import 'injection_container.dart';
import '../../features/tournament/domain/usecases/get_all_tournaments.dart';
import '../../features/season/domain/usecases/get_season_details.dart';
import '../../features/history/domain/usecases/get_tournament_history.dart';
import '../../features/statistics/domain/usecases/calculate_tournament_stats.dart';

// ============================================================================
// PATTERN 1: Using in StatefulWidget
// ============================================================================

/// Example of using use cases in a StatefulWidget
///
/// This is useful when you need to manage state manually.
class ExampleStatefulWidget extends StatefulWidget {
  const ExampleStatefulWidget({super.key});

  @override
  State<ExampleStatefulWidget> createState() => _ExampleStatefulWidgetState();
}

class _ExampleStatefulWidgetState extends State<ExampleStatefulWidget> {
  // Get use cases from service locator
  late final GetAllTournaments _getAllTournaments;

  List<dynamic> tournaments = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    // Retrieve use case from service locator in initState
    _getAllTournaments = sl<GetAllTournaments>();

    _loadTournaments();
  }

  Future<void> _loadTournaments() async {
    setState(() => isLoading = true);

    try {
      final result = await _getAllTournaments();
      setState(() {
        tournaments = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      itemCount: tournaments.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(tournaments[index].name),
        );
      },
    );
  }
}

// ============================================================================
// PATTERN 2: Using in StatelessWidget with FutureBuilder
// ============================================================================

/// Example of using use cases in a StatelessWidget with FutureBuilder
///
/// This is cleaner for simple cases where you just need to display data.
class ExampleStatelessWidget extends StatelessWidget {
  const ExampleStatelessWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Get use case directly in build method
    final getAllTournaments = sl<GetAllTournaments>();

    return FutureBuilder(
      future: getAllTournaments(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final tournaments = snapshot.data ?? [];

        return ListView.builder(
          itemCount: tournaments.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(tournaments[index].name),
            );
          },
        );
      },
    );
  }
}

// ============================================================================
// PATTERN 3: Using Multiple Use Cases
// ============================================================================

/// Example of using multiple use cases together
class ExampleMultipleUseCases extends StatefulWidget {
  final String tournamentName;
  final int year;

  const ExampleMultipleUseCases({
    super.key,
    required this.tournamentName,
    required this.year,
  });

  @override
  State<ExampleMultipleUseCases> createState() =>
      _ExampleMultipleUseCasesState();
}

class _ExampleMultipleUseCasesState extends State<ExampleMultipleUseCases> {
  // Get multiple use cases
  late final GetSeasonDetails _getSeasonDetails;
  late final GetTournamentHistory _getTournamentHistory;
  late final CalculateTournamentStats _calculateStats;

  dynamic season;
  List<dynamic> history = [];
  List<dynamic> stats = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    // Retrieve all needed use cases
    _getSeasonDetails = sl<GetSeasonDetails>();
    _getTournamentHistory = sl<GetTournamentHistory>();
    _calculateStats = sl<CalculateTournamentStats>();

    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => isLoading = true);

    try {
      // Execute multiple use cases in parallel
      final results = await Future.wait([
        _getSeasonDetails(
          tournamentName: widget.tournamentName,
          year: widget.year,
        ),
        _getTournamentHistory(widget.tournamentName),
        _calculateStats(widget.tournamentName),
      ]);

      setState(() {
        season = results[0];
        history = results[1] as List;
        stats = results[2] as List;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        Text('Season: ${season?.winnerName ?? "Unknown"}'),
        Text('History Events: ${history.length}'),
        Text('Statistics: ${stats.length}'),
      ],
    );
  }
}

// ============================================================================
// PATTERN 4: Using in Functions/Methods
// ============================================================================

/// Example of using use cases in standalone functions
Future<void> exampleFunction() async {
  // Get use case anywhere in the app
  final getAllTournaments = sl<GetAllTournaments>();

  // Use it
  final tournaments = await getAllTournaments();

  print('Found ${tournaments.length} tournaments');

  for (final tournament in tournaments) {
    print('- ${tournament.name}');
  }
}

/// Example of a helper method that uses service locator
Future<dynamic> fetchSeasonData(String tournamentName, int year) async {
  final getSeasonDetails = sl<GetSeasonDetails>();
  return await getSeasonDetails(
    tournamentName: tournamentName,
    year: year,
  );
}

// ============================================================================
// PATTERN 5: Using in Custom Providers/Controllers
// ============================================================================

/// Example of a custom controller/provider that uses service locator
class TournamentController {
  // Get use cases via service locator
  final _getAllTournaments = sl<GetAllTournaments>();
  final _getSeasonDetails = sl<GetSeasonDetails>();

  Future<List<dynamic>> loadTournaments() async {
    return await _getAllTournaments();
  }

  Future<dynamic> loadSeason(String name, int year) async {
    return await _getSeasonDetails(
      tournamentName: name,
      year: year,
    );
  }
}

// ============================================================================
// PATTERN 6: Checking if Dependencies are Initialized
// ============================================================================

/// Example of checking if DI container is initialized
Future<void> exampleCheckInitialization() async {
  if (isDependenciesInitialized) {
    print('Dependencies are ready!');
    // Safe to use sl<>
    final useCase = sl<GetAllTournaments>();
    final tournaments = await useCase();
    print('Loaded ${tournaments.length} tournaments');
  } else {
    print('Dependencies not initialized yet!');
    // Need to call initializeDependencies() first
  }
}

// ============================================================================
// BEST PRACTICES
// ============================================================================

/// ✅ DO: Get dependencies in initState() for StatefulWidgets
/// ✅ DO: Get dependencies directly in build() for simple StatelessWidgets
/// ✅ DO: Use FutureBuilder for simple async operations
/// ✅ DO: Execute multiple use cases with Future.wait() for parallel operations
/// ✅ DO: Create controllers/providers for complex logic
///
/// ❌ DON'T: Get dependencies in build() method of StatefulWidget (inefficient)
/// ❌ DON'T: Store use case results as global variables
/// ❌ DON'T: Modify the service locator after app initialization
/// ❌ DON'T: Use resetDependencies() in production (testing only)

// ============================================================================
// MIGRATION GUIDE: From Old Code to New Code
// ============================================================================

/// OLD WAY (Before Clean Architecture):
/// ```dart
/// import 'tournament.dart';
///
/// final tournaments = tournaments; // Global variable
/// ```
///
/// NEW WAY (With Clean Architecture + DI):
/// ```dart
/// import 'core/di/injection_container.dart';
/// import 'features/tournament/domain/usecases/get_all_tournaments.dart';
///
/// final getAllTournaments = sl<GetAllTournaments>();
/// final tournaments = await getAllTournaments();
/// ```

/// OLD WAY: Direct access to data
/// ```dart
/// final premierLeague = tournaments.firstWhere((t) => t.name == 'Premier League');
/// ```
///
/// NEW WAY: Through use case
/// ```dart
/// final getTournamentByName = sl<GetTournamentByName>();
/// final premierLeague = await getTournamentByName('Premier League');
/// ```
