// lib/features/statistics/domain/entities/tournament_stat.dart

import 'package:equatable/equatable.dart';

/// TournamentStat entity - represents statistical data for a tournament
///
/// Used for displaying tournament-wide statistics.
/// This is a domain entity - NO JSON serialization, NO Flutter dependencies.
class TournamentStat extends Equatable {
  /// Stat label/name (e.g., "Total Seasons", "Total Goals")
  final String label;

  /// Stat value (numeric)
  final num value;

  /// Optional icon for the stat
  final String? icon;

  /// Optional unit (e.g., "goals", "teams", "years")
  final String? unit;

  /// Stat category (e.g., "general", "records", "achievements")
  final String category;

  const TournamentStat({
    required this.label,
    required this.value,
    this.icon,
    this.unit,
    this.category = 'general',
  });

  /// Get formatted value (with unit if available)
  String get formattedValue {
    final valueStr = value.toString();
    if (unit != null && unit!.isNotEmpty) {
      return '$valueStr $unit';
    }
    return valueStr;
  }

  /// Get display text (label: value)
  String get displayText => '$label: $formattedValue';

  /// Check if stat has icon
  bool get hasIcon => icon != null && icon!.isNotEmpty;

  /// Check if stat has unit
  bool get hasUnit => unit != null && unit!.isNotEmpty;

  /// Get integer value (if value is numeric)
  int get intValue => value.toInt();

  /// Get double value
  double get doubleValue => value.toDouble();

  @override
  List<Object?> get props => [
        label,
        value,
        icon,
        unit,
        category,
      ];

  @override
  bool get stringify => true;
}
