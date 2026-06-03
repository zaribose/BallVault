// lib/features/history/domain/usecases/get_history_about_text.dart

import '../repositories/history_repository.dart';

/// Use case: Get history about text
///
/// Retrieves the "About" description text for a tournament's history page.
///
/// Usage:
/// ```dart
/// final aboutText = await getHistoryAboutText('World Cup');
/// ```
class GetHistoryAboutText {
  final HistoryRepository repository;

  GetHistoryAboutText(this.repository);

  /// Execute the use case
  ///
  /// [tournamentName] - Tournament name
  /// Returns about text or null if not available
  Future<String?> call(String tournamentName) async {
    if (tournamentName.isEmpty) {
      throw ArgumentError('Tournament name cannot be empty');
    }

    return await repository.getHistoryAboutText(tournamentName);
  }
}
