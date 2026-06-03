// lib/features/season/domain/usecases/get_fixtures.dart

import '../entities/match_fixture.dart';
import '../repositories/season_repository.dart';

/// Use case: Get fixtures
///
/// Retrieves all match fixtures for a specific season.
///
/// Usage:
/// ```dart
/// final fixtures = await getFixtures(
///   tournamentName: 'Champions League',
///   year: 2020,
/// );
/// ```
class GetFixtures {
  final SeasonRepository repository;

  GetFixtures(this.repository);

  /// Execute the use case
  ///
  /// [tournamentName] - Tournament name
  /// [year] - Season year
  /// Returns list of fixtures (empty if none available)
  Future<List<MatchFixture>> call({
    required String tournamentName,
    required int year,
  }) async {
    if (tournamentName.isEmpty) {
      throw ArgumentError('Tournament name cannot be empty');
    }

    if (year < 1900 || year > 2100) {
      throw ArgumentError('Invalid year: $year');
    }

    return await repository.getFixtures(
      tournamentName: tournamentName,
      year: year,
    );
  }
}
