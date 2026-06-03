// lib/features/history/data/models/timeline_event_model.dart

import '../../domain/entities/timeline_event.dart';

/// TimelineEventModel - Data model extending TimelineEvent entity
///
/// Adds JSON serialization/deserialization to the domain entity.
/// Used by data sources and repository implementations.
class TimelineEventModel extends TimelineEvent {
  const TimelineEventModel({
    required super.year,
    required super.title,
    required super.winner,
    super.winnerLogo,
    super.description,
    super.location,
    super.image,
  });

  /// Create TimelineEventModel from domain entity
  factory TimelineEventModel.fromEntity(TimelineEvent event) {
    return TimelineEventModel(
      year: event.year,
      title: event.title,
      winner: event.winner,
      winnerLogo: event.winnerLogo,
      description: event.description,
      location: event.location,
      image: event.image,
    );
  }

  /// Create TimelineEventModel from JSON
  factory TimelineEventModel.fromJson(Map<String, dynamic> json) {
    return TimelineEventModel(
      year: json['year'] as int,
      title: json['title'] as String,
      winner: json['winner'] as String,
      winnerLogo: json['winnerLogo'] as String?,
      description: json['description'] as String?,
      location: json['location'] as String?,
      image: json['image'] as String?,
    );
  }

  /// Create TimelineEventModel from raw Map (for hardcoded data)
  factory TimelineEventModel.fromMap(Map<dynamic, dynamic> map) {
    return TimelineEventModel(
      year: map['year'] as int? ?? 0,
      title: map['title'] as String? ?? '',
      winner: map['winner'] as String? ?? '',
      winnerLogo: map['winnerLogo'] as String?,
      description: map['description'] as String?,
      location: map['location'] as String?,
      image: map['image'] as String?,
    );
  }

  /// Convert TimelineEventModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'year': year,
      'title': title,
      'winner': winner,
      'winnerLogo': winnerLogo,
      'description': description,
      'location': location,
      'image': image,
    };
  }

  /// Create list of TimelineEventModel from raw list
  static List<TimelineEventModel> fromMapList(List<dynamic>? mapList) {
    if (mapList == null) return [];
    return mapList
        .map((item) => TimelineEventModel.fromMap(
              item as Map<dynamic, dynamic>,
            ))
        .toList();
  }
}
