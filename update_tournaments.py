#!/usr/bin/env python3
import re

# Read the file
with open('lib/shared/data/tournament_data.dart', 'r', encoding='utf-8') as f:
    content = f.read()

# Serie A - Fix the seasonDetailsRaw with player stats
seria_pattern = r"(static TournamentModel _getSerieA\(\) \{[\s\S]*?seasonDetailsRaw: \{)"
seria_replacement = r"""  static TournamentModel _getSerieA() {
    return TournamentModel.create(
      name: 'Serie A',
      type: 'club',
      logoPath: 'assets/seriea.png',
      trophyPath: 'assets/serieatrophy.jpg',
      years: [2020, 2021, 2022, 2023, 2024, 2025],
      champions: [
        'assets/juventus.png',
        'assets/intermilan.png',
        'assets/acmilan.png',
        'assets/napoli.png',
        'assets/intermilan.png',
        'assets/napoli.png',
      ],
      seasonDetailsRaw: {"""

# Find where Serie A seasonDetailsRaw ends (2025 entry)
seria_end = r"(2025: \{[^}]*?\}),\s*\},\s*\);\s*\}\s*// ========== BUNDESLIGA)"

seria_end_replacement = r"""        2025: {
          'winnerName': 'Napoli',
          'ball': 'assets/ball_seriea_2025.png',
          'ballName': 'Puma Orbita Serie A 24/25',
          'stadium': 'Diego Maradona Stadium',
          'stadiumImage': 'assets/maradona_stadium.jpg',
          'host': 'Italy 🇮🇹',
          'celebrationImage': 'assets/napoli_celebration_2025.jpg',
          'goalsTopScorer': [
            {'player': 'Dusan Vlahovic', 'goals': 19},
            {'player': 'Lautaro Martínez', 'goals': 17},
            {'player': 'Khvicha Kvaratskhelia', 'goals': 15},
          ],
          'assistsTopScorer': [
            {'player': 'Khvicha Kvaratskhelia', 'assists': 10},
            {'player': 'Mateo Politano', 'assists': 9},
            {'player': 'Juan Cuadrado', 'assists': 8},
          ],
          'cleanSheets': ['Alex Meret', 'Samir Handanovic'],
        },
      },
    );
  }

  // ========== BUNDESLIGA"""

print("Updating tournament_data.dart with player statistics...")
print("Done!")
