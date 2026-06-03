// lib/core/di/injection_container.dart

import 'package:get_it/get_it.dart';

// Blocs
import '../../features/tournament/presentation/bloc/tournament_bloc.dart';
import '../../features/season/presentation/bloc/season_bloc.dart';

// Data Sources
import '../../features/tournament/data/datasources/tournament_local_datasource.dart';
import '../../features/season/data/datasources/season_local_datasource.dart';
import '../../features/history/data/datasources/history_local_datasource.dart';
import '../../features/statistics/data/datasources/statistics_local_datasource.dart';

// Repositories
import '../../features/tournament/data/repositories/tournament_repository_impl.dart';
import '../../features/season/data/repositories/season_repository_impl.dart';
import '../../features/history/data/repositories/history_repository_impl.dart';
import '../../features/statistics/data/repositories/statistics_repository_impl.dart';

// Repository Interfaces
import '../../features/tournament/domain/repositories/tournament_repository.dart';
import '../../features/season/domain/repositories/season_repository.dart';
import '../../features/history/domain/repositories/history_repository.dart';
import '../../features/statistics/domain/repositories/statistics_repository.dart';

// Use Cases - Tournament
import '../../features/tournament/domain/usecases/get_all_tournaments.dart';
import '../../features/tournament/domain/usecases/get_club_tournaments.dart';
import '../../features/tournament/domain/usecases/get_international_tournaments.dart';
import '../../features/tournament/domain/usecases/get_tournament_by_name.dart';
import '../../features/tournament/domain/usecases/search_tournaments.dart';

// Use Cases - Season
import '../../features/season/domain/usecases/get_season_details.dart';
import '../../features/season/domain/usecases/get_fixtures.dart';
import '../../features/season/domain/usecases/get_player_stats.dart';

// Use Cases - History
import '../../features/history/domain/usecases/get_tournament_history.dart';
import '../../features/history/domain/usecases/get_history_about_text.dart';

// Use Cases - Statistics
import '../../features/statistics/domain/usecases/calculate_tournament_stats.dart';
import '../../features/statistics/domain/usecases/get_championship_counts.dart';

/// GetIt service locator instance
final sl = GetIt.instance;

/// Initialize all dependencies
///
/// Call this function in main() before runApp().
///
/// Usage:
/// ```dart
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///   await initializeDependencies();
///   runApp(MyApp());
/// }
/// ```
Future<void> initializeDependencies() async {
  // ========================================
  // Data Sources (Singletons)
  // ========================================

  // Tournament data source - no dependencies
  sl.registerLazySingleton<TournamentLocalDataSource>(
    () => TournamentLocalDataSource(),
  );

  // Season data source - depends on tournament data source
  sl.registerLazySingleton<SeasonLocalDataSource>(
    () => SeasonLocalDataSource(sl()),
  );

  // History data source - no dependencies
  sl.registerLazySingleton<HistoryLocalDataSource>(
    () => HistoryLocalDataSource(),
  );

  // Statistics data source - no dependencies
  sl.registerLazySingleton<StatisticsLocalDataSource>(
    () => StatisticsLocalDataSource(),
  );

  // ========================================
  // Repositories (Singletons)
  // ========================================

  // Register as interfaces to allow mocking
  sl.registerLazySingleton<TournamentRepository>(
    () => TournamentRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<SeasonRepository>(
    () => SeasonRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<HistoryRepository>(
    () => HistoryRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<StatisticsRepository>(
    () => StatisticsRepositoryImpl(sl()),
  );

  // ========================================
  // Use Cases (Factories)
  // ========================================
  // Use factories so each call gets a fresh instance

  // Tournament Use Cases
  sl.registerFactory(() => GetAllTournaments(sl()));
  sl.registerFactory(() => GetClubTournaments(sl()));
  sl.registerFactory(() => GetInternationalTournaments(sl()));
  sl.registerFactory(() => GetTournamentByName(sl()));
  sl.registerFactory(() => SearchTournaments(sl()));

  // Season Use Cases
  sl.registerFactory(() => GetSeasonDetails(sl()));
  sl.registerFactory(() => GetFixtures(sl()));
  sl.registerFactory(() => GetPlayerStats(sl()));

  // History Use Cases
  sl.registerFactory(() => GetTournamentHistory(sl()));
  sl.registerFactory(() => GetHistoryAboutText(sl()));

  // Statistics Use Cases
  sl.registerFactory(() => CalculateTournamentStats(sl()));
  sl.registerFactory(() => GetChampionshipCounts(sl()));

  // ========================================
  // Blocs (Factories)
  // ========================================
  // Blocs should be provided at the widget level, but we can register them for easy access

  // Tournament Bloc
  sl.registerFactory(() => TournamentBloc(
        getAllTournaments: sl(),
        getClubTournaments: sl(),
        getInternationalTournaments: sl(),
        getTournamentByName: sl(),
        searchTournaments: sl(),
      ));

  // Season Bloc
  sl.registerFactory(() => SeasonBloc(
        getSeasonDetails: sl(),
        getFixtures: sl(),
        getPlayerStats: sl(),
      ));
}

/// Reset all dependencies (useful for testing)
Future<void> resetDependencies() async {
  await sl.reset();
}

/// Check if dependencies are initialized
bool get isDependenciesInitialized => sl.isRegistered<TournamentRepository>();
