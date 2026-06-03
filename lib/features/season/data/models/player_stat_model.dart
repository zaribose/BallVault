// lib/features/season/data/models/player_stat_model.dart

import '../../domain/entities/player_stat.dart';

/// PlayerStatModel - Data model extending PlayerStat entity
///
/// Adds JSON serialization/deserialization to the domain entity.
/// Used by data sources and repository implementations.
class PlayerStatModel extends PlayerStat {
  const PlayerStatModel({
    required super.name,
    required super.team,
    required super.value,
    required super.type,
    super.image,
  });

  /// Create PlayerStatModel from domain entity
  factory PlayerStatModel.fromEntity(PlayerStat stat) {
    return PlayerStatModel(
      name: stat.name,
      team: stat.team,
      value: stat.value,
      type: stat.type,
      image: stat.image,
    );
  }

  /// Create PlayerStatModel from JSON
  factory PlayerStatModel.fromJson(Map<String, dynamic> json) {
    return PlayerStatModel(
      name: json['name'] as String,
      team: json['team'] as String,
      value: json['value'] as int,
      type: json['type'] as String,
      image: json['image'] as String?,
    );
  }

  /// Create PlayerStatModel from raw Map (for hardcoded data)
  /// Used for parsing the existing data format in tournament.dart
  factory PlayerStatModel.fromMap(Map<dynamic, dynamic> map, String statType) {
    return PlayerStatModel(
      name: map['name'] as String? ?? '',
      team: map['team'] as String? ?? '',
      value: map['value'] as int? ?? 0,
      type: statType,
      image: map['image'] as String?,
    );
  }

  /// Convert PlayerStatModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'team': team,
      'value': value,
      'type': type,
      'image': image,
    };
  }

  /// Create list of PlayerStatModel from raw list
  static List<PlayerStatModel> fromMapList(
    List<dynamic>? mapList,
    String statType,
  ) {
    if (mapList == null) return [];
    return mapList
        .map((item) => PlayerStatModel.fromMap(
              item as Map<dynamic, dynamic>,
              statType,
            ))
        .toList();
  }
}
