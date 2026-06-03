// lib/features/statistics/data/models/tournament_stat_model.dart

import '../../domain/entities/tournament_stat.dart';

/// TournamentStatModel - Data model extending TournamentStat entity
///
/// Adds JSON serialization/deserialization to the domain entity.
/// Used by data sources and repository implementations.
class TournamentStatModel extends TournamentStat {
  const TournamentStatModel({
    required super.label,
    required super.value,
    super.icon,
    super.unit,
    super.category = 'general',
  });

  /// Create TournamentStatModel from domain entity
  factory TournamentStatModel.fromEntity(TournamentStat stat) {
    return TournamentStatModel(
      label: stat.label,
      value: stat.value,
      icon: stat.icon,
      unit: stat.unit,
      category: stat.category,
    );
  }

  /// Create TournamentStatModel from JSON
  factory TournamentStatModel.fromJson(Map<String, dynamic> json) {
    return TournamentStatModel(
      label: json['label'] as String,
      value: json['value'] as num,
      icon: json['icon'] as String?,
      unit: json['unit'] as String?,
      category: json['category'] as String? ?? 'general',
    );
  }

  /// Create TournamentStatModel from raw Map (for hardcoded data)
  factory TournamentStatModel.fromMap(Map<dynamic, dynamic> map) {
    return TournamentStatModel(
      label: map['label'] as String? ?? '',
      value: map['value'] as num? ?? 0,
      icon: map['icon'] as String?,
      unit: map['unit'] as String?,
      category: map['category'] as String? ?? 'general',
    );
  }

  /// Convert TournamentStatModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'value': value,
      'icon': icon,
      'unit': unit,
      'category': category,
    };
  }

  /// Create stat with integer value
  factory TournamentStatModel.withIntValue({
    required String label,
    required int value,
    String? icon,
    String? unit,
    String category = 'general',
  }) {
    return TournamentStatModel(
      label: label,
      value: value,
      icon: icon,
      unit: unit,
      category: category,
    );
  }

  /// Create stat with double value
  factory TournamentStatModel.withDoubleValue({
    required String label,
    required double value,
    String? icon,
    String? unit,
    String category = 'general',
  }) {
    return TournamentStatModel(
      label: label,
      value: value,
      icon: icon,
      unit: unit,
      category: category,
    );
  }
}
