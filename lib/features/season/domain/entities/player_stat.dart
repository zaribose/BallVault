// lib/features/season/domain/entities/player_stat.dart

import 'package:equatable/equatable.dart';

/// PlayerStat entity - represents a player's statistical achievement
///
/// Used for top scorers, assists, clean sheets, and player of the match awards.
/// This is a domain entity - NO JSON serialization, NO Flutter dependencies.
class PlayerStat extends Equatable {
  /// Player name
  final String name;

  /// Team name
  final String team;

  /// Player image/photo path
  final String? image;

  /// Stat value (goals, assists, clean sheets count, or POTM awards)
  final int value;

  /// Stat type (e.g., 'goals', 'assists', 'cleansheets', 'potm')
  final String type;

  const PlayerStat({
    required this.name,
    required this.team,
    required this.value,
    required this.type,
    this.image,
  });

  /// Check if player has an image
  bool get hasImage => image != null && image!.isNotEmpty;

  /// Get display text for stat type
  String get statTypeDisplay {
    switch (type.toLowerCase()) {
      case 'goals':
        return 'Goals';
      case 'assists':
        return 'Assists';
      case 'cleansheets':
        return 'Clean Sheets';
      case 'potm':
        return 'Player of the Match';
      default:
        return type;
    }
  }

  /// Get emoji for stat type
  String get statEmoji {
    switch (type.toLowerCase()) {
      case 'goals':
        return '⚽';
      case 'assists':
        return '🎯';
      case 'cleansheets':
        return '🧤';
      case 'potm':
        return '🏅';
      default:
        return '📊';
    }
  }

  /// Get full display with value (e.g., "Mohamed Salah - 23 Goals")
  String get fullDisplay => '$name - $value ${statTypeDisplay.toLowerCase()}';

  /// Get short display (e.g., "M. Salah (23)")
  String get shortDisplay => '$name ($value)';

  @override
  List<Object?> get props => [
        name,
        team,
        image,
        value,
        type,
      ];

  @override
  bool get stringify => true;
}
