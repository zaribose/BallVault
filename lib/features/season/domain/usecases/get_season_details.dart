// lib/features/season/domain/usecases/get_season_details.dart

import '../../../tournament/domain/entities/season_details.dart';
import '../repositories/season_repository.dart';

/// Use case: Get season details
///
/// Retrieves complete season details including winner, ball, stadium, etc.
///
/// Usage:
/// ```dart
/// final details = await getSeasonDetails(
///   tournamentName: 'Premier League',
///   year: 2020,
/// );
/// ```
class GetSeasonDetails {
  final SeasonRepository repository;

  GetSeasonDetails(this.repository);

  /// Execute the use case
  ///
  /// [tournamentName] - Tournament name (e.g., "Premier League")
  /// [year] - Season year (e.g., 2020)
  /// Returns season details or null if not found
  Future<SeasonDetails?> call({
    required String tournamentName,
    required int year,
  }) async {
    if (tournamentName.isEmpty) {
      throw ArgumentError('Tournament name cannot be empty');
    }

    if (year < 1900 || year > 2100) {
      throw ArgumentError('Invalid year: $year');
    }

    return await repository.getSeasonDetails(
      tournamentName: tournamentName,
      year: year,
    );
  }
}
