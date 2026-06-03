/// Real-time player statistics for international tournaments
/// Contains top scorers, assisters, clean sheets, and player of tournament data
library;

class InternationalPlayerStats {
  /// FIFA World Cup Player Statistics
  static Map<int, Map<String, dynamic>> worldCupStats = {
    2022: {
      'topScorers': [
        {
          'name': 'Kylian Mbappé',
          'team': 'France',
          'nationality': 'France',
          'value': '8',
          'image': 'assets/players/mbappe.jpg',
        },
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '7',
          'image': 'assets/players/messi.jpg',
        },
        {
          'name': 'Julián Álvarez',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '4',
          'image': 'assets/players/alvarez.jpg',
        },
        {
          'name': 'Olivier Giroud',
          'team': 'France',
          'nationality': 'France',
          'value': '4',
          'image': 'assets/players/giroud.jpg',
        },
        {
          'name': 'Gonçalo Ramos',
          'team': 'Portugal',
          'nationality': 'Portugal',
          'value': '3',
          'image': 'assets/players/ramos.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '3',
          'image': 'assets/players/messi.jpg',
        },
        {
          'name': 'Antoine Griezmann',
          'team': 'France',
          'nationality': 'France',
          'value': '3',
          'image': 'assets/players/griezmann.jpg',
        },
        {
          'name': 'Bruno Fernandes',
          'team': 'Portugal',
          'nationality': 'Portugal',
          'value': '3',
          'image': 'assets/players/bruno.jpg',
        },
        {
          'name': 'Harry Kane',
          'team': 'England',
          'nationality': 'England',
          'value': '3',
          'image': 'assets/players/kane.jpg',
        },
        {
          'name': 'Ivan Perišić',
          'team': 'Croatia',
          'nationality': 'Croatia',
          'value': '3',
          'image': 'assets/players/perisic.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Emiliano Martínez',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '5',
          'image': 'assets/players/martinez_emi.jpg',
        },
        {
          'name': 'Yassine Bounou',
          'team': 'Morocco',
          'nationality': 'Morocco',
          'value': '5',
          'image': 'assets/players/bounou.jpg',
        },
        {
          'name': 'Dominik Livaković',
          'team': 'Croatia',
          'nationality': 'Croatia',
          'value': '4',
          'image': 'assets/players/livakovic.jpg',
        },
        {
          'name': 'Hugo Lloris',
          'team': 'France',
          'nationality': 'France',
          'value': '4',
          'image': 'assets/players/lloris.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': 'Player of the Tournament',
          'image': 'assets/players/messi.jpg',
        },
      ],
    },
    2018: {
      'topScorers': [
        {
          'name': 'Harry Kane',
          'team': 'England',
          'nationality': 'England',
          'value': '6',
          'image': 'assets/players/kane.jpg',
        },
        {
          'name': 'Antoine Griezmann',
          'team': 'France',
          'nationality': 'France',
          'value': '4',
          'image': 'assets/players/griezmann.jpg',
        },
        {
          'name': 'Romelu Lukaku',
          'team': 'Belgium',
          'nationality': 'Belgium',
          'value': '4',
          'image': 'assets/players/lukaku.jpg',
        },
        {
          'name': 'Cristiano Ronaldo',
          'team': 'Portugal',
          'nationality': 'Portugal',
          'value': '4',
          'image': 'assets/players/ronaldo.jpg',
        },
        {
          'name': 'Denis Cheryshev',
          'team': 'Russia',
          'nationality': 'Russia',
          'value': '4',
          'image': 'assets/players/cheryshev.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Paul Pogba',
          'team': 'France',
          'nationality': 'France',
          'value': '3',
          'image': 'assets/players/pogba.jpg',
        },
        {
          'name': 'Eden Hazard',
          'team': 'Belgium',
          'nationality': 'Belgium',
          'value': '3',
          'image': 'assets/players/hazard.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Hugo Lloris',
          'team': 'France',
          'nationality': 'France',
          'value': '4',
          'image': 'assets/players/lloris.jpg',
        },
        {
          'name': 'Thibaut Courtois',
          'team': 'Belgium',
          'nationality': 'Belgium',
          'value': '4',
          'image': 'assets/players/courtois.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Luka Modrić',
          'team': 'Croatia',
          'nationality': 'Croatia',
          'value': 'Player of the Tournament',
          'image': 'assets/players/modric.jpg',
        },
      ],
    },
    2014: {
      'topScorers': [
        {
          'name': 'James Rodríguez',
          'team': 'Colombia',
          'nationality': 'Colombia',
          'value': '6',
          'image': 'assets/players/james.jpg',
        },
        {
          'name': 'Thomas Müller',
          'team': 'Germany',
          'nationality': 'Germany',
          'value': '5',
          'image': 'assets/players/muller.jpg',
        },
        {
          'name': 'Neymar Jr',
          'team': 'Brazil',
          'nationality': 'Brazil',
          'value': '4',
          'image': 'assets/players/neymar.jpg',
        },
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '4',
          'image': 'assets/players/messi.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Toni Kroos',
          'team': 'Germany',
          'nationality': 'Germany',
          'value': '4',
          'image': 'assets/players/kroos.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Manuel Neuer',
          'team': 'Germany',
          'nationality': 'Germany',
          'value': '4',
          'image': 'assets/players/neuer.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': 'Player of the Tournament',
          'image': 'assets/players/messi.jpg',
        },
      ],
    },
  };

  /// UEFA Euro Player Statistics
  static Map<int, Map<String, dynamic>> euroStats = {
    2024: {
      'topScorers': [
        {
          'name': 'Harry Kane',
          'team': 'England',
          'nationality': 'England',
          'value': '3',
          'image': 'assets/players/kane.jpg',
        },
        {
          'name': 'Dani Olmo',
          'team': 'Spain',
          'nationality': 'Spain',
          'value': '3',
          'image': 'assets/players/olmo.jpg',
        },
        {
          'name': 'Cody Gakpo',
          'team': 'Netherlands',
          'nationality': 'Netherlands',
          'value': '3',
          'image': 'assets/players/gakpo.jpg',
        },
        {
          'name': 'Georges Mikautadze',
          'team': 'Georgia',
          'nationality': 'Georgia',
          'value': '3',
          'image': 'assets/players/mikautadze.jpg',
        },
        {
          'name': 'Jamal Musiala',
          'team': 'Germany',
          'nationality': 'Germany',
          'value': '3',
          'image': 'assets/players/musiala.jpg',
        },
        {
          'name': 'Fabian Ruiz',
          'team': 'Spain',
          'nationality': 'Spain',
          'value': '3',
          'image': 'assets/players/ruiz.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Lamine Yamal',
          'team': 'Spain',
          'nationality': 'Spain',
          'value': '4',
          'image': 'assets/players/yamal.jpg',
        },
        {
          'name': 'Nico Williams',
          'team': 'Spain',
          'nationality': 'Spain',
          'value': '3',
          'image': 'assets/players/nico.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Unai Simón',
          'team': 'Spain',
          'nationality': 'Spain',
          'value': '5',
          'image': 'assets/players/simon.jpg',
        },
        {
          'name': 'Mike Maignan',
          'team': 'France',
          'nationality': 'France',
          'value': '4',
          'image': 'assets/players/maignan.jpg',
        },
        {
          'name': 'Gianluigi Donnarumma',
          'team': 'Italy',
          'nationality': 'Italy',
          'value': '3',
          'image': 'assets/players/donnarumma.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Rodri',
          'team': 'Spain',
          'nationality': 'Spain',
          'value': 'Player of the Tournament',
          'image': 'assets/players/rodri.jpg',
        },
      ],
    },
    2020: {
      'topScorers': [
        {
          'name': 'Cristiano Ronaldo',
          'team': 'Portugal',
          'nationality': 'Portugal',
          'value': '5',
          'image': 'assets/players/ronaldo.jpg',
        },
        {
          'name': 'Patrik Schick',
          'team': 'Czech Republic',
          'nationality': 'Czech Republic',
          'value': '5',
          'image': 'assets/players/schick.jpg',
        },
        {
          'name': 'Karim Benzema',
          'team': 'France',
          'nationality': 'France',
          'value': '4',
          'image': 'assets/players/benzema.jpg',
        },
        {
          'name': 'Romelu Lukaku',
          'team': 'Belgium',
          'nationality': 'Belgium',
          'value': '4',
          'image': 'assets/players/lukaku.jpg',
        },
        {
          'name': 'Harry Kane',
          'team': 'England',
          'nationality': 'England',
          'value': '4',
          'image': 'assets/players/kane.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Paul Pogba',
          'team': 'France',
          'nationality': 'France',
          'value': '4',
          'image': 'assets/players/pogba.jpg',
        },
        {
          'name': 'Steven Zuber',
          'team': 'Switzerland',
          'nationality': 'Switzerland',
          'value': '3',
          'image': 'assets/players/zuber.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Gianluigi Donnarumma',
          'team': 'Italy',
          'nationality': 'Italy',
          'value': '5',
          'image': 'assets/players/donnarumma.jpg',
        },
        {
          'name': 'Kasper Schmeichel',
          'team': 'Denmark',
          'nationality': 'Denmark',
          'value': '4',
          'image': 'assets/players/schmeichel.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Gianluigi Donnarumma',
          'team': 'Italy',
          'nationality': 'Italy',
          'value': 'Player of the Tournament',
          'image': 'assets/players/donnarumma.jpg',
        },
      ],
    },
    2016: {
      'topScorers': [
        {
          'name': 'Antoine Griezmann',
          'team': 'France',
          'nationality': 'France',
          'value': '6',
          'image': 'assets/players/griezmann.jpg',
        },
        {
          'name': 'Cristiano Ronaldo',
          'team': 'Portugal',
          'nationality': 'Portugal',
          'value': '3',
          'image': 'assets/players/ronaldo.jpg',
        },
        {
          'name': 'Olivier Giroud',
          'team': 'France',
          'nationality': 'France',
          'value': '3',
          'image': 'assets/players/giroud.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Mesut Özil',
          'team': 'Germany',
          'nationality': 'Germany',
          'value': '3',
          'image': 'assets/players/ozil.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Rui Patrício',
          'team': 'Portugal',
          'nationality': 'Portugal',
          'value': '5',
          'image': 'assets/players/patricio.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Antoine Griezmann',
          'team': 'France',
          'nationality': 'France',
          'value': 'Player of the Tournament',
          'image': 'assets/players/griezmann.jpg',
        },
      ],
    },
  };

  /// Copa América Player Statistics
  static Map<int, Map<String, dynamic>> copaAmericaStats = {
    2024: {
      'topScorers': [
        {
          'name': 'Lautaro Martínez',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '5',
          'image': 'assets/players/lautaro.jpg',
        },
        {
          'name': 'Darwin Núñez',
          'team': 'Uruguay',
          'nationality': 'Uruguay',
          'value': '4',
          'image': 'assets/players/nunez.jpg',
        },
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '3',
          'image': 'assets/players/messi.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '4',
          'image': 'assets/players/messi.jpg',
        },
        {
          'name': 'James Rodríguez',
          'team': 'Colombia',
          'nationality': 'Colombia',
          'value': '3',
          'image': 'assets/players/james.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Emiliano Martínez',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '4',
          'image': 'assets/players/martinez_emi.jpg',
        },
        {
          'name': 'Claudio Bravo',
          'team': 'Chile',
          'nationality': 'Chile',
          'value': '3',
          'image': 'assets/players/bravo.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'James Rodríguez',
          'team': 'Colombia',
          'nationality': 'Colombia',
          'value': 'Player of the Tournament',
          'image': 'assets/players/james.jpg',
        },
      ],
    },
    2021: {
      'topScorers': [
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '4',
          'image': 'assets/players/messi.jpg',
        },
        {
          'name': 'Luis Díaz',
          'team': 'Colombia',
          'nationality': 'Colombia',
          'value': '4',
          'image': 'assets/players/diaz.jpg',
        },
        {
          'name': 'Lautaro Martínez',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '3',
          'image': 'assets/players/lautaro.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '5',
          'image': 'assets/players/messi.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Emiliano Martínez',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': '5',
          'image': 'assets/players/martinez_emi.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Lionel Messi',
          'team': 'Argentina',
          'nationality': 'Argentina',
          'value': 'Player of the Tournament',
          'image': 'assets/players/messi.jpg',
        },
      ],
    },
    2019: {
      'topScorers': [
        {
          'name': 'Everton',
          'team': 'Brazil',
          'nationality': 'Brazil',
          'value': '3',
          'image': 'assets/players/everton.jpg',
        },
        {
          'name': 'Paolo Guerrero',
          'team': 'Peru',
          'nationality': 'Peru',
          'value': '3',
          'image': 'assets/players/guerrero.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Dani Alves',
          'team': 'Brazil',
          'nationality': 'Brazil',
          'value': '3',
          'image': 'assets/players/alves.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Alisson Becker',
          'team': 'Brazil',
          'nationality': 'Brazil',
          'value': '4',
          'image': 'assets/players/alisson.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Dani Alves',
          'team': 'Brazil',
          'nationality': 'Brazil',
          'value': 'Player of the Tournament',
          'image': 'assets/players/alves.jpg',
        },
      ],
    },
  };

  /// AFCON Player Statistics
  static Map<int, Map<String, dynamic>> afconStats = {
    2023: {
      'topScorers': [
        {
          'name': 'Emilio Nsue',
          'team': 'Equatorial Guinea',
          'nationality': 'Equatorial Guinea',
          'value': '5',
          'image': 'assets/players/nsue.jpg',
        },
        {
          'name': 'Sébastien Haller',
          'team': 'Ivory Coast',
          'nationality': 'Ivory Coast',
          'value': '5',
          'image': 'assets/players/haller.jpg',
        },
        {
          'name': 'Mostafa Mohamed',
          'team': 'Egypt',
          'nationality': 'Egypt',
          'value': '3',
          'image': 'assets/players/mohamed.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Mohamed Salah',
          'team': 'Egypt',
          'nationality': 'Egypt',
          'value': '3',
          'image': 'assets/players/salah.jpg',
        },
        {
          'name': 'Simon Adingra',
          'team': 'Ivory Coast',
          'nationality': 'Ivory Coast',
          'value': '3',
          'image': 'assets/players/adingra.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Yahia Fofana',
          'team': 'Ivory Coast',
          'nationality': 'Ivory Coast',
          'value': '5',
          'image': 'assets/players/fofana.jpg',
        },
        {
          'name': 'Ronwen Williams',
          'team': 'South Africa',
          'nationality': 'South Africa',
          'value': '4',
          'image': 'assets/players/williams.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'William Troost-Ekong',
          'team': 'Nigeria',
          'nationality': 'Nigeria',
          'value': 'Player of the Tournament',
          'image': 'assets/players/ekong.jpg',
        },
      ],
    },
    2021: {
      'topScorers': [
        {
          'name': 'Vincent Aboubakar',
          'team': 'Cameroon',
          'nationality': 'Cameroon',
          'value': '8',
          'image': 'assets/players/aboubakar.jpg',
        },
        {
          'name': 'Karl Toko Ekambi',
          'team': 'Cameroon',
          'nationality': 'Cameroon',
          'value': '5',
          'image': 'assets/players/ekambi.jpg',
        },
        {
          'name': 'Sofiane Boufal',
          'team': 'Morocco',
          'nationality': 'Morocco',
          'value': '3',
          'image': 'assets/players/boufal.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Sadio Mané',
          'team': 'Senegal',
          'nationality': 'Senegal',
          'value': '3',
          'image': 'assets/players/mane.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Édouard Mendy',
          'team': 'Senegal',
          'nationality': 'Senegal',
          'value': '5',
          'image': 'assets/players/mendy.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Sadio Mané',
          'team': 'Senegal',
          'nationality': 'Senegal',
          'value': 'Player of the Tournament',
          'image': 'assets/players/mane.jpg',
        },
      ],
    },
    2019: {
      'topScorers': [
        {
          'name': 'Odion Ighalo',
          'team': 'Nigeria',
          'nationality': 'Nigeria',
          'value': '5',
          'image': 'assets/players/ighalo.jpg',
        },
        {
          'name': 'Adam Ounas',
          'team': 'Algeria',
          'nationality': 'Algeria',
          'value': '3',
          'image': 'assets/players/ounas.jpg',
        },
        {
          'name': 'Sadio Mané',
          'team': 'Senegal',
          'nationality': 'Senegal',
          'value': '3',
          'image': 'assets/players/mane.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Riyad Mahrez',
          'team': 'Algeria',
          'nationality': 'Algeria',
          'value': '3',
          'image': 'assets/players/mahrez.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Rais M\'Bolhi',
          'team': 'Algeria',
          'nationality': 'Algeria',
          'value': '5',
          'image': 'assets/players/mbolhi.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Riyad Mahrez',
          'team': 'Algeria',
          'nationality': 'Algeria',
          'value': 'Player of the Tournament',
          'image': 'assets/players/mahrez.jpg',
        },
      ],
    },
  };

  /// Asian Cup Player Statistics
  static Map<int, Map<String, dynamic>> asianCupStats = {
    2023: {
      'topScorers': [
        {
          'name': 'Aymen Hussein',
          'team': 'Iraq',
          'nationality': 'Iraq',
          'value': '5',
          'image': 'assets/players/hussein.jpg',
        },
        {
          'name': 'Mehdi Taremi',
          'team': 'Iran',
          'nationality': 'Iran',
          'value': '4',
          'image': 'assets/players/taremi.jpg',
        },
        {
          'name': 'Akram Afif',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': '4',
          'image': 'assets/players/afif.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Akram Afif',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': '4',
          'image': 'assets/players/afif.jpg',
        },
        {
          'name': 'Hassan Al-Haydos',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': '3',
          'image': 'assets/players/haydos.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Meshaal Barsham',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': '5',
          'image': 'assets/players/barsham.jpg',
        },
        {
          'name': 'Hassan Al-Haydos',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': '4',
          'image': 'assets/players/haydos.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Akram Afif',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': 'Player of the Tournament',
          'image': 'assets/players/afif.jpg',
        },
      ],
    },
    2019: {
      'topScorers': [
        {
          'name': 'Almoez Ali',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': '9',
          'image': 'assets/players/almoez.jpg',
        },
        {
          'name': 'Harry Kewell',
          'team': 'Australia',
          'nationality': 'Australia',
          'value': '4',
          'image': 'assets/players/kewell.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Akram Afif',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': '10',
          'image': 'assets/players/afif.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Saad Al-Sheeb',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': '6',
          'image': 'assets/players/sheeb.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Akram Afif',
          'team': 'Qatar',
          'nationality': 'Qatar',
          'value': 'Player of the Tournament',
          'image': 'assets/players/afif.jpg',
        },
      ],
    },
    2015: {
      'topScorers': [
        {
          'name': 'Ali Mabkhout',
          'team': 'UAE',
          'nationality': 'UAE',
          'value': '5',
          'image': 'assets/players/mabkhout.jpg',
        },
        {
          'name': 'Jang Hyun-soo',
          'team': 'South Korea',
          'nationality': 'South Korea',
          'value': '3',
          'image': 'assets/players/jang.jpg',
        },
      ],
      'topAssists': [
        {
          'name': 'Omar Abdulrahman',
          'team': 'UAE',
          'nationality': 'UAE',
          'value': '4',
          'image': 'assets/players/omar.jpg',
        },
      ],
      'cleanSheets': [
        {
          'name': 'Mathew Ryan',
          'team': 'Australia',
          'nationality': 'Australia',
          'value': '4',
          'image': 'assets/players/ryan.jpg',
        },
      ],
      'playerOfTournament': [
        {
          'name': 'Massimo Luongo',
          'team': 'Australia',
          'nationality': 'Australia',
          'value': 'Player of the Tournament',
          'image': 'assets/players/luongo.jpg',
        },
      ],
    },
  };

  /// Get player stats for a specific tournament and year
  static Map<String, dynamic>? getStats(String tournamentName, int year) {
    switch (tournamentName) {
      case 'FIFA World Cup':
        return worldCupStats[year];
      case 'UEFA Euro':
        return euroStats[year];
      case 'Copa América':
        return copaAmericaStats[year];
      case 'AFCON':
        return afconStats[year];
      case 'Asian Cup':
        return asianCupStats[year];
      default:
        return null;
    }
  }

  /// Get all available years for a tournament
  static List<int> getAvailableYears(String tournamentName) {
    switch (tournamentName) {
      case 'FIFA World Cup':
        return worldCupStats.keys.toList()..sort((a, b) => b.compareTo(a));
      case 'UEFA Euro':
        return euroStats.keys.toList()..sort((a, b) => b.compareTo(a));
      case 'Copa América':
        return copaAmericaStats.keys.toList()..sort((a, b) => b.compareTo(a));
      case 'AFCON':
        return afconStats.keys.toList()..sort((a, b) => b.compareTo(a));
      case 'Asian Cup':
        return asianCupStats.keys.toList()..sort((a, b) => b.compareTo(a));
      default:
        return [];
    }
  }

  /// Check if tournament has player stats data
  static bool hasPlayerStats(String tournamentName) {
    return ['FIFA World Cup', 'UEFA Euro', 'Copa América', 'AFCON', 'Asian Cup']
        .contains(tournamentName);
  }
}
