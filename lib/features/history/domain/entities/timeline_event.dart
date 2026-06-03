// lib/features/history/domain/entities/timeline_event.dart

import 'package:equatable/equatable.dart';

/// TimelineEvent entity - represents a historical event in a tournament
///
/// Used for displaying tournament history timeline.
/// This is a domain entity - NO JSON serialization, NO Flutter dependencies.
class TimelineEvent extends Equatable {
  /// Event year
  final int year;

  /// Event title/description
  final String title;

  /// Winner name (team or country)
  final String winner;

  /// Winner logo/flag path
  final String? winnerLogo;

  /// Additional event details/description
  final String? description;

  /// Event location (host country/city)
  final String? location;

  /// Event image path
  final String? image;

  const TimelineEvent({
    required this.year,
    required this.title,
    required this.winner,
    this.winnerLogo,
    this.description,
    this.location,
    this.image,
  });

  /// Get display year (formatted)
  String get yearDisplay => year.toString();

  /// Get full title with year (e.g., "2020 - Liverpool")
  String get fullTitle => '$year - $winner';

  /// Check if event has winner logo
  bool get hasWinnerLogo => winnerLogo != null && winnerLogo!.isNotEmpty;

  /// Check if event has description
  bool get hasDescription => description != null && description!.isNotEmpty;

  /// Check if event has location
  bool get hasLocation => location != null && location!.isNotEmpty;

  /// Check if event has image
  bool get hasImage => image != null && image!.isNotEmpty;

  @override
  List<Object?> get props => [
        year,
        title,
        winner,
        winnerLogo,
        description,
        location,
        image,
      ];

  @override
  bool get stringify => true;
}
