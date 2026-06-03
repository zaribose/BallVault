/// Real-time player statistics for club tournaments
/// Contains top scorers, assisters, clean sheets, and player of season data
library;

class ClubPlayerStats {
  /// Premier League Player Statistics
  static Map<int, Map<String, dynamic>> premierLeagueStats = {
    2024: {
      'topScorers': [
        {
          'name': 'Erling Haaland',
          'team': 'Manchester City',
          'nationality': 'Norway',
          'value': '27',
          'image': 'assets/players/haaland.jpg',
        },
        {
          'name': 'Cole Palmer',
          'team': 'Chelsea',
          'nationality': 'England',
          'value': '22',
          'image': 'assets/players/palmer.jpg',
        },
        {
          'name': 'Alexander Isak',
          'team': 'Newcastle United',
          'nationality': 'Sweden',
          'value': '21',
          'image': 'assets/players/isak.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Cole Palmer',
          'team': 'Chelsea',
          'nationality': 'England',
          'value': '11',
          'image': 'assets/players/palmer.jpg',
        },
        {
          'name': 'Bukayo Saka',
          'team': 'Arsenal',
          'nationality': 'England',
          'value': '10',
          'image': 'assets/players/saka.jpg',
        },
        {
          'name': 'Mohamed Salah',
          'team': 'Liverpool',
          'nationality': 'Egypt',
          'value': '10',
          'image': 'assets/players/salah.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'David Raya',
          'team': 'Arsenal',
          'nationality': 'Spain',
          'value': '16',
          'image': 'assets/players/raya.jpg',
        },
        {
          'name': 'Alisson Becker',
          'team': 'Liverpool',
          'nationality': 'Brazil',
          'value': '13',
          'image': 'assets/players/alisson.jpg',
        },
        {
          'name': 'Ederson',
          'team': 'Manchester City',
          'nationality': 'Brazil',
          'value': '12',
          'image': 'assets/players/ederson.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Phil Foden',
          'team': 'Manchester City',
          'nationality': 'England',
          'value': 'PFA Player of the Year',
          'image': 'assets/players/foden.jpg',
        },
      ],
    },
    2023: {
      'topScorers': [
        {
          'name': 'Erling Haaland',
          'team': 'Manchester City',
          'nationality': 'Norway',
          'value': '36',
          'image': 'assets/players/haaland.jpg',
        },
        {
          'name': 'Harry Kane',
          'team': 'Tottenham',
          'nationality': 'England',
          'value': '30',
          'image': 'assets/players/kane.jpg',
        },
        {
          'name': 'Ivan Toney',
          'team': 'Brentford',
          'nationality': 'England',
          'value': '20',
          'image': 'assets/players/toney.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Kevin De Bruyne',
          'team': 'Manchester City',
          'nationality': 'Belgium',
          'value': '16',
          'image': 'assets/players/debruyne.jpg',
        },
        {
          'name': 'Bruno Fernandes',
          'team': 'Manchester United',
          'nationality': 'Portugal',
          'value': '8',
          'image': 'assets/players/bruno.jpg',
        },
        {
          'name': 'Martin Ødegaard',
          'team': 'Arsenal',
          'nationality': 'Norway',
          'value': '8',
          'image': 'assets/players/odegaard.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'David De Gea',
          'team': 'Manchester United',
          'nationality': 'Spain',
          'value': '17',
          'image': 'assets/players/degea.jpg',
        },
        {
          'name': 'Aaron Ramsdale',
          'team': 'Arsenal',
          'nationality': 'England',
          'value': '14',
          'image': 'assets/players/ramsdale.jpg',
        },
        {
          'name': 'Alisson Becker',
          'team': 'Liverpool',
          'nationality': 'Brazil',
          'value': '13',
          'image': 'assets/players/alisson.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Erling Haaland',
          'team': 'Manchester City',
          'nationality': 'Norway',
          'value': 'PFA Player of the Year',
          'image': 'assets/players/haaland.jpg',
        },
      ],
    },
  };

  /// La Liga Player Statistics
  static Map<int, Map<String, dynamic>> laLigaStats = {
    2024: {
      'topScorers': [
        {
          'name': 'Artem Dovbyk',
          'team': 'Girona',
          'nationality': 'Ukraine',
          'value': '24',
          'image': 'assets/players/dovbyk.jpg',
        },
        {
          'name': 'Alexander Sørloth',
          'team': 'Villarreal',
          'nationality': 'Norway',
          'value': '23',
          'image': 'assets/players/sorloth.jpg',
        },
        {
          'name': 'Robert Lewandowski',
          'team': 'Barcelona',
          'nationality': 'Poland',
          'value': '19',
          'image': 'assets/players/lewandowski.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Iago Aspas',
          'team': 'Celta Vigo',
          'nationality': 'Spain',
          'value': '13',
          'image': 'assets/players/aspas.jpg',
        },
        {
          'name': 'Lamine Yamal',
          'team': 'Barcelona',
          'nationality': 'Spain',
          'value': '10',
          'image': 'assets/players/yamal.jpg',
        },
        {
          'name': 'Jude Bellingham',
          'team': 'Real Madrid',
          'nationality': 'England',
          'value': '8',
          'image': 'assets/players/bellingham.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Jan Oblak',
          'team': 'Atlético Madrid',
          'nationality': 'Slovenia',
          'value': '17',
          'image': 'assets/players/oblak.jpg',
        },
        {
          'name': 'Paulo Gazzaniga',
          'team': 'Girona',
          'nationality': 'Argentina',
          'value': '15',
          'image': 'assets/players/gazzaniga.jpg',
        },
        {
          'name': 'Unai Simón',
          'team': 'Athletic Bilbao',
          'nationality': 'Spain',
          'value': '12',
          'image': 'assets/players/simon.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Jude Bellingham',
          'team': 'Real Madrid',
          'nationality': 'England',
          'value': 'La Liga Player of the Season',
          'image': 'assets/players/bellingham.jpg',
        },
      ],
    },
    2023: {
      'topScorers': [
        {
          'name': 'Robert Lewandowski',
          'team': 'Barcelona',
          'nationality': 'Poland',
          'value': '23',
          'image': 'assets/players/lewandowski.jpg',
        },
        {
          'name': 'Karim Benzema',
          'team': 'Real Madrid',
          'nationality': 'France',
          'value': '19',
          'image': 'assets/players/benzema.jpg',
        },
        {
          'name': 'Borja Iglesias',
          'team': 'Real Betis',
          'nationality': 'Spain',
          'value': '13',
          'image': 'assets/players/borja.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Ousmane Dembélé',
          'team': 'Barcelona',
          'nationality': 'France',
          'value': '14',
          'image': 'assets/players/dembele.jpg',
        },
        {
          'name': 'Vinícius Jr',
          'team': 'Real Madrid',
          'nationality': 'Brazil',
          'value': '10',
          'image': 'assets/players/vinicius.jpg',
        },
        {
          'name': 'Iago Aspas',
          'team': 'Celta Vigo',
          'nationality': 'Spain',
          'value': '10',
          'image': 'assets/players/aspas.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Marc-André ter Stegen',
          'team': 'Barcelona',
          'nationality': 'Germany',
          'value': '19',
          'image': 'assets/players/terstegen.jpg',
        },
        {
          'name': 'Jan Oblak',
          'team': 'Atlético Madrid',
          'nationality': 'Slovenia',
          'value': '15',
          'image': 'assets/players/oblak.jpg',
        },
        {
          'name': 'Thibaut Courtois',
          'team': 'Real Madrid',
          'nationality': 'Belgium',
          'value': '14',
          'image': 'assets/players/courtois.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Robert Lewandowski',
          'team': 'Barcelona',
          'nationality': 'Poland',
          'value': 'La Liga Player of the Season',
          'image': 'assets/players/lewandowski.jpg',
        },
      ],
    },
  };

  /// Serie A Player Statistics
  static Map<int, Map<String, dynamic>> serieAStats = {
    2024: {
      'topScorers': [
        {
          'name': 'Lautaro Martínez',
          'team': 'Inter Milan',
          'nationality': 'Argentina',
          'value': '24',
          'image': 'assets/players/lautaro.jpg',
        },
        {
          'name': 'Dusan Vlahović',
          'team': 'Juventus',
          'nationality': 'Serbia',
          'value': '16',
          'image': 'assets/players/vlahovic.jpg',
        },
        {
          'name': 'Marcus Thuram',
          'team': 'Inter Milan',
          'nationality': 'France',
          'value': '13',
          'image': 'assets/players/thuram.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Teun Koopmeiners',
          'team': 'Atalanta',
          'nationality': 'Netherlands',
          'value': '11',
          'image': 'assets/players/koopmeiners.jpg',
        },
        {
          'name': 'Federico Dimarco',
          'team': 'Inter Milan',
          'nationality': 'Italy',
          'value': '9',
          'image': 'assets/players/dimarco.jpg',
        },
        {
          'name': 'Rafael Leão',
          'team': 'AC Milan',
          'nationality': 'Portugal',
          'value': '9',
          'image': 'assets/players/leao.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Yann Sommer',
          'team': 'Inter Milan',
          'nationality': 'Switzerland',
          'value': '19',
          'image': 'assets/players/sommer.jpg',
        },
        {
          'name': 'Mike Maignan',
          'team': 'AC Milan',
          'nationality': 'France',
          'value': '16',
          'image': 'assets/players/maignan.jpg',
        },
        {
          'name': 'Wojciech Szczęsny',
          'team': 'Juventus',
          'nationality': 'Poland',
          'value': '14',
          'image': 'assets/players/szczesny.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Lautaro Martínez',
          'team': 'Inter Milan',
          'nationality': 'Argentina',
          'value': 'Serie A MVP',
          'image': 'assets/players/lautaro.jpg',
        },
      ],
    },
    2023: {
      'topScorers': [
        {
          'name': 'Victor Osimhen',
          'team': 'Napoli',
          'nationality': 'Nigeria',
          'value': '26',
          'image': 'assets/players/osimhen.jpg',
        },
        {
          'name': 'Lautaro Martínez',
          'team': 'Inter Milan',
          'nationality': 'Argentina',
          'value': '21',
          'image': 'assets/players/lautaro.jpg',
        },
        {
          'name': 'Ciro Immobile',
          'team': 'Lazio',
          'nationality': 'Italy',
          'value': '15',
          'image': 'assets/players/immobile.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Khvicha Kvaratskhelia',
          'team': 'Napoli',
          'nationality': 'Georgia',
          'value': '10',
          'image': 'assets/players/kvara.jpg',
        },
        {
          'name': 'Federico Dimarco',
          'team': 'Inter Milan',
          'nationality': 'Italy',
          'value': '9',
          'image': 'assets/players/dimarco.jpg',
        },
        {
          'name': 'Rafael Leão',
          'team': 'AC Milan',
          'nationality': 'Portugal',
          'value': '9',
          'image': 'assets/players/leao.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Alex Meret',
          'team': 'Napoli',
          'nationality': 'Italy',
          'value': '20',
          'image': 'assets/players/meret.jpg',
        },
        {
          'name': 'André Onana',
          'team': 'Inter Milan',
          'nationality': 'Cameroon',
          'value': '18',
          'image': 'assets/players/onana.jpg',
        },
        {
          'name': 'Mike Maignan',
          'team': 'AC Milan',
          'nationality': 'France',
          'value': '15',
          'image': 'assets/players/maignan.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Victor Osimhen',
          'team': 'Napoli',
          'nationality': 'Nigeria',
          'value': 'Serie A MVP',
          'image': 'assets/players/osimhen.jpg',
        },
      ],
    },
  };

  /// Bundesliga Player Statistics
  static Map<int, Map<String, dynamic>> bundesligaStats = {
    2024: {
      'topScorers': [
        {
          'name': 'Harry Kane',
          'team': 'Bayern Munich',
          'nationality': 'England',
          'value': '36',
          'image': 'assets/players/kane.jpg',
        },
        {
          'name': 'Serhou Guirassy',
          'team': 'VfB Stuttgart',
          'nationality': 'Guinea',
          'value': '28',
          'image': 'assets/players/guirassy.jpg',
        },
        {
          'name': 'Loïs Openda',
          'team': 'RB Leipzig',
          'nationality': 'Belgium',
          'value': '24',
          'image': 'assets/players/openda.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Florian Wirtz',
          'team': 'Bayer Leverkusen',
          'nationality': 'Germany',
          'value': '18',
          'image': 'assets/players/wirtz.jpg',
        },
        {
          'name': 'Granit Xhaka',
          'team': 'Bayer Leverkusen',
          'nationality': 'Switzerland',
          'value': '12',
          'image': 'assets/players/xhaka.jpg',
        },
        {
          'name': 'Jamal Musiala',
          'team': 'Bayern Munich',
          'nationality': 'Germany',
          'value': '10',
          'image': 'assets/players/musiala.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Lukas Hradecky',
          'team': 'Bayer Leverkusen',
          'nationality': 'Finland',
          'value': '15',
          'image': 'assets/players/hradecky.jpg',
        },
        {
          'name': 'Manuel Neuer',
          'team': 'Bayern Munich',
          'nationality': 'Germany',
          'value': '13',
          'image': 'assets/players/neuer.jpg',
        },
        {
          'name': 'Alexander Nübel',
          'team': 'VfB Stuttgart',
          'nationality': 'Germany',
          'value': '11',
          'image': 'assets/players/nubel.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Florian Wirtz',
          'team': 'Bayer Leverkusen',
          'nationality': 'Germany',
          'value': 'Bundesliga Player of the Season',
          'image': 'assets/players/wirtz.jpg',
        },
      ],
    },
    2023: {
      'topScorers': [
        {
          'name': 'Niclas Füllkrug',
          'team': 'Werder Bremen',
          'nationality': 'Germany',
          'value': '16',
          'image': 'assets/players/fullkrug.jpg',
        },
        {
          'name': 'Serge Gnabry',
          'team': 'Bayern Munich',
          'nationality': 'Germany',
          'value': '14',
          'image': 'assets/players/gnabry.jpg',
        },
        {
          'name': 'Christopher Nkunku',
          'team': 'RB Leipzig',
          'nationality': 'France',
          'value': '13',
          'image': 'assets/players/nkunku.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Thomas Müller',
          'team': 'Bayern Munich',
          'nationality': 'Germany',
          'value': '12',
          'image': 'assets/players/muller.jpg',
        },
        {
          'name': 'Joshua Kimmich',
          'team': 'Bayern Munich',
          'nationality': 'Germany',
          'value': '11',
          'image': 'assets/players/kimmich.jpg',
        },
        {
          'name': 'Leroy Sané',
          'team': 'Bayern Munich',
          'nationality': 'Germany',
          'value': '10',
          'image': 'assets/players/sane.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Yann Sommer',
          'team': 'Bayern Munich',
          'nationality': 'Switzerland',
          'value': '13',
          'image': 'assets/players/sommer.jpg',
        },
        {
          'name': 'Gregor Kobel',
          'team': 'Borussia Dortmund',
          'nationality': 'Switzerland',
          'value': '11',
          'image': 'assets/players/kobel.jpg',
        },
        {
          'name': 'Rafał Gikiewicz',
          'team': 'Augsburg',
          'nationality': 'Poland',
          'value': '9',
          'image': 'assets/players/gikiewicz.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Jamal Musiala',
          'team': 'Bayern Munich',
          'nationality': 'Germany',
          'value': 'Bundesliga Player of the Season',
          'image': 'assets/players/musiala.jpg',
        },
      ],
    },
  };

  /// Ligue 1 Player Statistics
  static Map<int, Map<String, dynamic>> ligue1Stats = {
    2024: {
      'topScorers': [
        {
          'name': 'Kylian Mbappé',
          'team': 'Paris Saint-Germain',
          'nationality': 'France',
          'value': '27',
          'image': 'assets/players/mbappe.jpg',
        },
        {
          'name': 'Alexandre Lacazette',
          'team': 'Lyon',
          'nationality': 'France',
          'value': '19',
          'image': 'assets/players/lacazette.jpg',
        },
        {
          'name': 'Jonathan David',
          'team': 'Lille',
          'nationality': 'Canada',
          'value': '19',
          'image': 'assets/players/david.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Kylian Mbappé',
          'team': 'Paris Saint-Germain',
          'nationality': 'France',
          'value': '7',
          'image': 'assets/players/mbappe.jpg',
        },
        {
          'name': 'Pierre-Emile Højbjerg',
          'team': 'Marseille',
          'nationality': 'Denmark',
          'value': '7',
          'image': 'assets/players/hojbjerg.jpg',
        },
        {
          'name': 'Ainsley Maitland-Niles',
          'team': 'Lyon',
          'nationality': 'England',
          'value': '6',
          'image': 'assets/players/maitlandniles.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Donnarumma',
          'team': 'Paris Saint-Germain',
          'nationality': 'Italy',
          'value': '18',
          'image': 'assets/players/donnarumma.jpg',
        },
        {
          'name': 'Pau López',
          'team': 'Marseille',
          'nationality': 'Spain',
          'value': '14',
          'image': 'assets/players/paulopez.jpg',
        },
        {
          'name': 'Lucas Chevalier',
          'team': 'Lille',
          'nationality': 'France',
          'value': '12',
          'image': 'assets/players/chevalier.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Kylian Mbappé',
          'team': 'Paris Saint-Germain',
          'nationality': 'France',
          'value': 'Ligue 1 Player of the Year',
          'image': 'assets/players/mbappe.jpg',
        },
      ],
    },
    2023: {
      'topScorers': [
        {
          'name': 'Kylian Mbappé',
          'team': 'Paris Saint-Germain',
          'nationality': 'France',
          'value': '29',
          'image': 'assets/players/mbappe.jpg',
        },
        {
          'name': 'Alexandre Lacazette',
          'team': 'Lyon',
          'nationality': 'France',
          'value': '27',
          'image': 'assets/players/lacazette.jpg',
        },
        {
          'name': 'Jonathan David',
          'team': 'Lille',
          'nationality': 'Canada',
          'value': '24',
          'image': 'assets/players/david.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Lionel Messi',
          'team': 'Paris Saint-Germain',
          'nationality': 'Argentina',
          'value': '16',
          'image': 'assets/players/messi.jpg',
        },
        {
          'name': 'Neymar Jr',
          'team': 'Paris Saint-Germain',
          'nationality': 'Brazil',
          'value': '11',
          'image': 'assets/players/neymar.jpg',
        },
        {
          'name': 'Khephren Thuram',
          'team': 'Nice',
          'nationality': 'France',
          'value': '9',
          'image': 'assets/players/thuramnk.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Donnarumma',
          'team': 'Paris Saint-Germain',
          'nationality': 'Italy',
          'value': '19',
          'image': 'assets/players/donnarumma.jpg',
        },
        {
          'name': 'Pau López',
          'team': 'Marseille',
          'nationality': 'Spain',
          'value': '16',
          'image': 'assets/players/paulopez.jpg',
        },
        {
          'name': 'Anthony Lopes',
          'team': 'Lyon',
          'nationality': 'Portugal',
          'value': '14',
          'image': 'assets/players/lopes.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Lionel Messi',
          'team': 'Paris Saint-Germain',
          'nationality': 'Argentina',
          'value': 'Ligue 1 Player of the Year',
          'image': 'assets/players/messi.jpg',
        },
      ],
    },
  };

  /// Check if a tournament has player stats available
  static bool hasPlayerStats(String tournamentName) {
    switch (tournamentName) {
      case 'Premier League':
        return premierLeagueStats.isNotEmpty;
      case 'La Liga':
        return laLigaStats.isNotEmpty;
      case 'Serie A':
        return serieAStats.isNotEmpty;
      case 'Bundesliga':
        return bundesligaStats.isNotEmpty;
      case 'Ligue 1':
        return ligue1Stats.isNotEmpty;
      default:
        return false;
    }
  }

  /// Get available years for a tournament
  static List<int> getAvailableYears(String tournamentName) {
    Map<int, Map<String, dynamic>>? stats;
    switch (tournamentName) {
      case 'Premier League':
        stats = premierLeagueStats;
        break;
      case 'La Liga':
        stats = laLigaStats;
        break;
      case 'Serie A':
        stats = serieAStats;
        break;
      case 'Bundesliga':
        stats = bundesligaStats;
        break;
      case 'Ligue 1':
        stats = ligue1Stats;
        break;
      default:
        return [];
    }
    return stats.keys.toList()..sort((a, b) => b.compareTo(a));
  }

  /// Get player stats for a specific tournament and year
  static Map<String, dynamic>? getStats(String tournamentName, int year) {
    Map<int, Map<String, dynamic>>? stats;
    switch (tournamentName) {
      case 'Premier League':
        stats = premierLeagueStats;
        break;
      case 'La Liga':
        stats = laLigaStats;
        break;
      case 'Serie A':
        stats = serieAStats;
        break;
      case 'Bundesliga':
        stats = bundesligaStats;
        break;
      case 'Ligue 1':
        stats = ligue1Stats;
        break;
      default:
        return null;
    }
    return stats[year];
  }
}
