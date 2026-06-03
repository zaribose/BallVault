// lib/history_page.dart
import 'package:flutter/material.dart';
import '../../features/tournament/domain/entities/tournament.dart';
import '../../core/theme/tournament_colors.dart';

class HistoryPage extends StatefulWidget {
  final Tournament tournament;

  const HistoryPage({super.key, required this.tournament});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late PageController _pageController;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent =
        TournamentColors.getPrimaryColorFromGradient(widget.tournament.name);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "History",
          style: TextStyle(
            color: Colors.grey.shade900,
            fontWeight: FontWeight.w700,
            fontSize: 18,
            letterSpacing: 0.3,
          ),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.grey.shade800),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Trophy image - large and prominent at top
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(40, 24, 40, 32),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withOpacity(0.20),
                      blurRadius: 16,
                      spreadRadius: 2,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      Image.asset(
                        widget.tournament.trophyPath,
                        height: 210,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 210,
                            width: double.infinity,
                            color: Colors.grey.shade100,
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.emoji_events,
                              size: 120,
                              color: accent,
                            ),
                          );
                        },
                      ),
                      // Soft overlay to blend with the rest of the page.
                      Container(
                        height: 210,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.white.withOpacity(0.02),
                              Colors.white.withOpacity(0.18),
                            ],
                            stops: const [0.0, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Header section - tournament name and subtitle
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                children: [
                  // Tournament name
                  Text(
                    widget.tournament.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey.shade900,
                      fontWeight: FontWeight.w800,
                      fontSize: 26,
                      letterSpacing: -0.5,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Subtitle
                  Text(
                    _getSubtitle(widget.tournament.name),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Icon-based info bar
                  _buildIconInfoBar(accent),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Editorial paragraph with expand/collapse
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedCrossFade(
                    firstChild: Text(
                      _getShortEditorial(widget.tournament.name),
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        height: 1.7,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.1,
                      ),
                    ),
                    secondChild: Text(
                      _getFullEditorial(widget.tournament.name),
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        height: 1.7,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.1,
                      ),
                    ),
                    crossFadeState: _isExpanded
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 300),
                  ),
                  const SizedBox(height: 8),
                  // Read more / Show less button
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isExpanded = !_isExpanded;
                      });
                    },
                    child: Row(
                      children: [
                        Text(
                          _isExpanded ? "Show less" : "Read more",
                          style: TextStyle(
                            color: accent,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          _isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: accent,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Timeline section header - minimal
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  Container(
                    width: 3,
                    height: 20,
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Timeline",
                    style: TextStyle(
                      color: Colors.grey.shade900,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "Swipe →",
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Swipeable timeline cards - simplified
            _buildSwipeableTimeline(context, widget.tournament.name, accent),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Icon-based info bar widget
  Widget _buildIconInfoBar(Color accent) {
    final info = _getIconInfo(widget.tournament.name);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildInfoChip(
          icon: Icons.public,
          label: info['competition']!,
          accent: accent,
        ),
        const SizedBox(width: 12),
        _buildInfoChip(
          icon: Icons.location_on_outlined,
          label: info['region']!,
          accent: accent,
        ),
        const SizedBox(width: 12),
        _buildInfoChip(
          icon: Icons.shield_outlined,
          label: info['type']!,
          accent: accent,
        ),
      ],
    );
  }

  // Individual info chip
  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color accent,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: accent.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: accent.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: accent),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: accent,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  // Get icon info for tournament
  Map<String, String> _getIconInfo(String name) {
    switch (name) {
      case "Premier League":
        return {
          "competition": "FA",
          "region": "England",
          "type": "Club",
        };
      case "La Liga":
        return {
          "competition": "RFEF",
          "region": "Spain",
          "type": "Club",
        };
      case "Serie A":
        return {
          "competition": "FIGC",
          "region": "Italy",
          "type": "Club",
        };
      case "Bundesliga":
        return {
          "competition": "DFB",
          "region": "Germany",
          "type": "Club",
        };
      case "Ligue 1":
        return {
          "competition": "LFP",
          "region": "France",
          "type": "Club",
        };
      case "UEFA Champions League":
        return {
          "competition": "UEFA",
          "region": "Europe",
          "type": "Club",
        };
      case "Europa League":
        return {
          "competition": "UEFA",
          "region": "Europe",
          "type": "Club",
        };
      case "Conference League":
        return {
          "competition": "UEFA",
          "region": "Europe",
          "type": "Club",
        };
      case "FIFA World Cup":
        return {
          "competition": "FIFA",
          "region": "Global",
          "type": "National",
        };
      case "UEFA Euro":
        return {
          "competition": "UEFA",
          "region": "Europe",
          "type": "National",
        };
      case "Copa América":
        return {
          "competition": "CONMEBOL",
          "region": "S. America",
          "type": "National",
        };
      case "AFCON":
        return {
          "competition": "CAF",
          "region": "Africa",
          "type": "National",
        };
      case "Asian Cup":
        return {
          "competition": "AFC",
          "region": "Asia",
          "type": "National",
        };
      default:
        return {
          "competition": "—",
          "region": "—",
          "type": "—",
        };
    }
  }

  // Get subtitle for tournament
  String _getSubtitle(String name) {
    switch (name) {
      case "Premier League":
        return "England's Elite Competition";
      case "La Liga":
        return "Spanish Football Excellence";
      case "Serie A":
        return "Italy's Premier Division";
      case "Bundesliga":
        return "German Football Tradition";
      case "Ligue 1":
        return "France's Top Flight";
      case "UEFA Champions League":
        return "Europe's Premier Club Competition";
      case "Europa League":
        return "Continental Glory";
      case "Conference League":
        return "Europe's Newest Competition";
      case "FIFA World Cup":
        return "The Ultimate Prize";
      case "UEFA Euro":
        return "Continental Championship";
      case "Copa América":
        return "South American Excellence";
      case "AFCON":
        return "Africa's Football Showcase";
      case "Asian Cup":
        return "Asian Football Championship";
      default:
        return "Football Heritage";
    }
  }

  // Get short editorial (3-4 lines)
  String _getShortEditorial(String name) {
    switch (name) {
      case "Premier League":
        return "Founded in 1992, the Premier League transformed English football into a global phenomenon. From Manchester United's treble to Leicester's miracle, it has become the world's most-watched league.";
      case "La Liga":
        return "Since 1929, La Liga has been synonymous with technical brilliance and attacking football. Home to the eternal El Clásico rivalry, Spanish clubs have dominated Europe.";
      case "Serie A":
        return "Born in 1898, Serie A represents Italian football's rich tradition of tactical mastery. Known as 'Il Calcio', it has shaped the global game through defensive innovation.";
      case "Bundesliga":
        return "Founded in 1963, the Bundesliga embodies German football's commitment to attacking play and fan culture. Unique ownership rules preserve community roots and financial sustainability.";
      case "Ligue 1":
        return "Established in 1932, Ligue 1 has been a breeding ground for world-class talent. French football's emphasis on youth development has produced more World Cup winners than any nation.";
      case "UEFA Champions League":
        return "Born as the European Cup in 1955, the Champions League represents the pinnacle of club football. From Real Madrid's dominance to Liverpool's miracles, it's where legends are made.";
      case "Europa League":
        return "Originally the UEFA Cup since 1971, the Europa League offers mid-sized clubs a path to continental glory. Dramatic knockout rounds celebrate football's diversity across Europe.";
      case "Conference League":
        return "Launched in 2021, the Conference League represents UEFA's most inclusive continental tournament. It offers clubs from smaller nations opportunities for European glory.";
      case "FIFA World Cup":
        return "First held in 1930, the World Cup is the greatest sporting event on Earth. Every four years, it brings together nations in a festival of football, passion, and pride.";
      case "UEFA Euro":
        return "Beginning in 1960, the European Championship has grown to rival the World Cup in quality and drama. It showcases Europe's footballing excellence every four years.";
      case "Copa América":
        return "Founded in 1916, Copa América is the world's oldest continental championship. It showcases South America's unique footballing culture of technical brilliance and competitive fire.";
      case "AFCON":
        return "Established in 1957, the Africa Cup of Nations has grown from three nations to a 24-team tournament. It showcases African football's explosive growth and exceptional talent.";
      case "Asian Cup":
        return "Founded in 1956, the Asian Cup is the second-oldest continental championship. The tournament has evolved to a major global event featuring 24 nations.";
      default:
        return "A tournament rich in history, filled with legendary moments.";
    }
  }

  // Get full editorial (expanded version)
  String _getFullEditorial(String name) {
    switch (name) {
      case "Premier League":
        return "Founded in 1992 when England's top-tier clubs broke away from the Football League, the Premier League transformed English football into a global phenomenon. This revolutionary move capitalized on lucrative television rights, quickly making it the most-watched and commercially successful league worldwide. From Manchester United's historic treble to Arsenal's Invincibles, Chelsea's Abramovich era to Manchester City's Guardiola dynasty, and Leicester City's miraculous 5000-1 title win, the league has produced unforgettable moments. Liverpool's emotional first title in 30 years and Sergio Agüero's 93:20 goal exemplify the drama that captivates billions globally.";
      case "La Liga":
        return "Since its founding in 1929, La Liga has been synonymous with technical brilliance, attacking football, and individual flair. Home to the eternal El Clásico rivalry between Real Madrid and Barcelona—the most watched club match globally—Spanish football has shaped generations. The galácticos era brought Zidane, Ronaldo, and Beckham to the Bernabéu, while Barcelona's golden generation under Guardiola redefined football with tiki-taka, featuring Messi, Xavi, and Iniesta. Spanish clubs have dominated European competitions for decades, with La Liga teams winning more European trophies than any other league, establishing Spain as the undisputed epicenter of continental success.";
      case "Serie A":
        return "Born in 1898, Serie A represents Italian football's rich tradition of tactical innovation, defensive mastery, and passionate club cultures. Known as 'Il Calcio', Italian football has shaped the global game through the development of catenaccio, zonal marking, and tactical sophistication that influenced generations of coaches. The league has produced legendary clubs like Juventus, AC Milan, and Inter Milan, whose European dominance in the 1980s and 1990s established Serie A as the world's premier league. Iconic rivalries such as the Derby della Madonnina and Derby d'Italia showcase the passion and intensity that defines Italian football culture.";
      case "Bundesliga":
        return "Founded in 1963, the Bundesliga embodies German football's commitment to attacking play, passionate fan culture, and financial sustainability. Unlike other major leagues, the Bundesliga maintains unique fan-ownership rules (50+1 rule) that preserve clubs' community roots and prevent excessive commercialization. This approach hasn't prevented success—Bayern Munich's European dominance and Borussia Dortmund's Champions League triumph demonstrate German football's quality. The league leads Europe in attendance, with passionate supporters creating an electric atmosphere. Combined with competitive balance, youth development, and fiscal responsibility, the Bundesliga represents a sustainable model that other leagues study.";
      case "Ligue 1":
        return "Established in 1932, Ligue 1 has been a crucial breeding ground for world-class talent that shapes global football. French football's emphasis on technical development and youth academies has produced more World Cup winners than any other nation, making Ligue 1 an essential pipeline for future superstars. Saint-Étienne's European Cup finals, Marseille's 1993 Champions League victory (France's only), Lyon's seven consecutive titles, and Monaco's remarkable title-winning academy graduates have defined different eras. PSG's Qatari investment era has attracted Neymar, Mbappé, and Messi, elevating the league's global profile while maintaining its reputation as football's premier talent factory.";
      case "UEFA Champions League":
        return "Born as the European Cup in 1955 to determine Europe's greatest team, the Champions League has evolved into the world's most prestigious club competition. Real Madrid dominated the early era with five consecutive titles, establishing themselves as European royalty. The 1992 rebranding introduced the iconic anthem and group stage format, expanding commercial power. Liverpool's dominance in the 1970s-80s, AC Milan's Sacchi era, and Ajax's total football revolution shaped football history. Manchester United's 1999 stoppage-time comeback, Liverpool's 'Miracle of Istanbul' (overcoming 3-0 against AC Milan), Barcelona's Guardiola triumphs, and Real Madrid's unprecedented three consecutive titles under Zidane have created moments that transcend sport, where legends are made and history is written on football's grandest stage.";
      case "Europa League":
        return "Originally founded as the UEFA Cup in 1971, the Europa League has developed its own prestigious identity as Europe's second-tier club competition. It provides a crucial pathway for mid-sized clubs to achieve continental glory, offering dramatic knockout football and opportunities to upset the established order. Sevilla's record seven titles have established the Spaniards as the competition's kings. The tournament rewards consistency and squad depth, producing surprise champions and breakthrough performances from emerging teams and young players. Recent reforms have increased prestige, with the winner earning automatic Champions League qualification. The Europa League celebrates football's diversity, giving clubs from smaller leagues their moment in the European spotlight.";
      case "Conference League":
        return "Launched in 2021, the UEFA Europa Conference League represents UEFA's most inclusive continental tournament and newest club competition. Designed to give clubs from smaller European nations more opportunities for European football, it has quickly established itself as a beloved competition. Roma's inaugural triumph under José Mourinho, West Ham's run to the final, and Olympiacos making history have already created memorable moments. The tournament offers dreams of continental glory to teams rarely in the spotlight, expanding European competition's reach while maintaining competitive quality. It celebrates football's diversity across the continent, providing valuable experience and revenue to clubs that previously had limited European opportunities.";
      case "FIFA World Cup":
        return "First held in 1930 in Uruguay, the FIFA World Cup is the greatest sporting event on Earth. Held every four years, it brings together nations from every continent in a month-long festival of football, passion, and national pride. No other sporting competition commands such global attention, uniting billions across cultures and borders. Legendary moments define World Cup history: Pelé's emergence at 17 in 1958, Maradona's 'Hand of God' and 'Goal of the Century' in 1986, Zinedine Zidane's headbutt in 2006, and Lionel Messi finally lifting the trophy in 2022. Five-time champions Brazil embody beautiful football, while Germany, Italy, Argentina, France, Uruguay, England, and Spain have all tasted glory. The World Cup transcends sport, creating moments of pure joy, heartbreak, and national identity that unite humanity through the beautiful game.";
      case "UEFA Euro":
        return "Beginning in 1960, the UEFA European Championship has grown to rival the World Cup in quality and drama. Held every four years, it showcases Europe's footballing excellence and produces tournaments of incredible tactical sophistication and competitive intensity among the continent's elite nations. Spain's historic dominance (2008-2012) saw them win three consecutive major tournaments with revolutionary tiki-taka, featuring Xavi, Iniesta, and Villa. Germany's efficiency, France's flair, Italy's resilience, and surprising triumphs like Greece 2004 and Denmark 1992 have created unforgettable moments. The tournament's expansion to 24 teams has increased inclusivity while maintaining exceptional quality, making the Euros a premier showcase of world football's highest level.";
      case "Copa América":
        return "Founded in 1916, Copa América is the world's oldest continental football championship and South America's premier international tournament. Steeped in passion, history, and intense rivalries, it showcases the continent's unique footballing culture—technical brilliance, competitive fire, and emotional intensity that defines South American football identity. Argentina and Uruguay have dominated historically with 15 titles each, while Brazil's 9 championships and Chile's recent golden generation have added to the rich tapestry. Classic rivalries—Argentina vs Brazil, Uruguay vs Argentina—produce matches of unmatched intensity. The 2021 tournament proved especially emotional as Lionel Messi finally captured his first major international trophy with Argentina at the Maracanã, defeating Brazil to complete his legendary career.";
      case "AFCON":
        return "Established in 1957 with just three nations, the Africa Cup of Nations has grown into a 24-team tournament that showcases African football's explosive growth, exceptional talent, and vibrant cultures from across the continent. Egypt leads with 7 titles, while Cameroon, Ghana, Nigeria, and Ivory Coast have all experienced golden eras. The tournament has launched legends who became global superstars: Samuel Eto'o, Didier Drogba, Jay-Jay Okocha, George Weah, and Mohamed Salah all made names at AFCON before conquering Europe. The competition's unique timing (held during European season) creates fascinating dynamics as African players return home. Recent tournaments have produced incredible drama, passionate celebrations, and moments of pure footballing brilliance that capture global attention.";
      case "Asian Cup":
        return "Founded in 1956, the AFC Asian Cup is Asia's premier international football tournament and the second-oldest continental championship after Copa América. As Asian football has experienced remarkable growth and development, the tournament has evolved from a small regional competition to a major global event featuring 24 nations from the world's most populous continent. Japan leads with 4 titles, showcasing technical excellence and organizational prowess. Saudi Arabia's dominance in the 1980s-90s, Australia's impact since joining in 2007 (winning in 2015), and Qatar's recent emergence (winning as hosts in 2019) have defined different eras. The tournament reflects Asia's growing footballing stature, with increased investment, infrastructure, and talent development elevating the competition's quality and global profile.";
      default:
        return "A tournament rich in history, filled with legendary moments and unforgettable champions. Through decades of competition, it has grown into an important part of global football culture, producing iconic matches, celebrated winners, and memories that transcend generations of fans worldwide.";
    }
  }

  // ---------- Swipeable floating card timeline ----------
  Widget _buildSwipeableTimeline(
    BuildContext context,
    String tournamentName,
    Color accent,
  ) {
    final items = _getTimelineData(tournamentName);

    return SizedBox(
      height: 520,
      child: PageView.builder(
        controller: _pageController,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: _pageController,
            builder: (context, child) {
              double value = 0.0;
              if (_pageController.position.haveDimensions) {
                value = index.toDouble() - (_pageController.page ?? 0);
                value = (value * 0.038).clamp(-1, 1);
              }

              // Scale and rotate effect for cards
              final double scale = 1 - (value.abs() * 0.15);
              final double rotate = value * 0.05;

              return Transform(
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(rotate)
                  ..scale(scale),
                alignment: Alignment.center,
                child: child,
              );
            },
            child:
                _buildTimelineCard(items[index], accent, index, items.length),
          );
        },
      ),
    );
  }

  // Build individual timeline card - simplified and clean
  Widget _buildTimelineCard(
    Map<String, String> item,
    Color accent,
    int index,
    int total,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 30,
            spreadRadius: 0,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Year - prominent and clean
            Text(
              item['year']!,
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w800,
                fontSize: 48,
                letterSpacing: -1.5,
                height: 1.0,
              ),
            ),

            const SizedBox(height: 12),

            // Simple divider
            Container(
              width: 40,
              height: 2,
              decoration: BoxDecoration(
                color: accent.withOpacity(0.3),
                borderRadius: BorderRadius.circular(1),
              ),
            ),

            const SizedBox(height: 20),

            // Event description - clean typography
            Text(
              item['event']!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade800,
                height: 1.6,
                fontSize: 17,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.1,
              ),
            ),

            const SizedBox(height: 32),

            // Minimal progress dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                total,
                (i) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == index ? 20 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == index ? accent : accent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Timeline data ----------
  List<Map<String, String>> _getTimelineData(String tournamentName) {
    switch (tournamentName) {
      case "Premier League":
        return [
          {"year": "1992", "event": "Premier League founded"},
          {"year": "1999", "event": "Manchester United win the treble"},
          {"year": "2004", "event": "Arsenal completes the Invincibles season"},
          {"year": "2012", "event": "Aguero's iconic 93:20 title goal"},
          {"year": "2020", "event": "Liverpool ends 30-year title wait"},
        ];
      case "La Liga":
        return [
          {"year": "1929", "event": "La Liga founded"},
          {
            "year": "1960",
            "event": "Real Madrid wins 5th straight European Cup"
          },
          {"year": "2009", "event": "Barcelona's historic sextuple"},
          {"year": "2014", "event": "Atletico Madrid breaks duopoly"},
          {"year": "2017", "event": "Real Madrid wins La Liga and UCL double"},
        ];
      case "Serie A":
        return [
          {"year": "1898", "event": "Italian Championship begins"},
          {"year": "1985", "event": "Verona's miracle Scudetto"},
          {"year": "1996", "event": "Juventus wins Champions League"},
          {"year": "2007", "event": "Inter dominates post-Calciopoli"},
          {"year": "2020", "event": "Juventus's 9th consecutive title"},
        ];
      case "Bundesliga":
        return [
          {"year": "1963", "event": "Bundesliga founded"},
          {"year": "1974", "event": "Bayern begins European dominance"},
          {"year": "1997", "event": "Borussia Dortmund wins Champions League"},
          {"year": "2013", "event": "Bayern completes historic treble"},
          {"year": "2020", "event": "Bayern wins 8th consecutive title"},
        ];
      case "Ligue 1":
        return [
          {"year": "1932", "event": "Ligue 1 founded"},
          {"year": "1976", "event": "Saint-Étienne reaches European Cup final"},
          {"year": "1993", "event": "Marseille wins Champions League"},
          {"year": "2008", "event": "Lyon wins 7th consecutive title"},
          {"year": "2020", "event": "PSG reaches first Champions League final"},
        ];
      case "Europa League":
        return [
          {"year": "1971", "event": "UEFA Cup founded"},
          {"year": "2006", "event": "Sevilla begins their dominance"},
          {"year": "2009", "event": "Rebranded as Europa League"},
          {"year": "2016", "event": "Sevilla wins record 5th title"},
          {"year": "2022", "event": "Eintracht Frankfurt's miracle run"},
        ];
      case "Conference League":
        return [
          {"year": "2021", "event": "Conference League inaugurated"},
          {"year": "2022", "event": "Roma wins inaugural final"},
          {"year": "2023", "event": "West Ham reaches final"},
          {"year": "2024", "event": "Olympiacos makes history"},
          {"year": "2025", "event": "Competition continues to grow"},
        ];
      case "FIFA World Cup":
        return [
          {"year": "1930", "event": "First World Cup hosted by Uruguay"},
          {"year": "1958", "event": "Pelé stuns the world at 17"},
          {"year": "1986", "event": "Maradona's legendary tournament"},
          {"year": "2010", "event": "Spain wins their first World Cup"},
          {"year": "2022", "event": "Messi completes his legacy"},
        ];
      case "UEFA Euro":
        return [
          {"year": "1960", "event": "First European Championship"},
          {"year": "1988", "event": "Van Basten's impossible volley"},
          {"year": "2004", "event": "Greece's miracle triumph"},
          {"year": "2012", "event": "Spain completes historic treble"},
          {"year": "2021", "event": "Italy wins at Wembley"},
        ];
      case "UEFA Champions League":
        return [
          {"year": "1956", "event": "Real Madrid's first European Cup"},
          {"year": "1960", "event": "Real Madrid win fifth straight title"},
          {"year": "1968", "event": "Manchester United triumph at Wembley"},
          {"year": "1999", "event": "United's stoppage-time comeback"},
          {"year": "2005", "event": "Liverpool's Miracle of Istanbul"},
          {"year": "2014", "event": "Real Madrid's La Décima"},
          {"year": "2018", "event": "Madrid complete three-peat"},
        ];
      case "Copa América":
        return [
          {"year": "1916", "event": "First Copa América tournament"},
          {"year": "1959", "event": "Argentina dominates the era"},
          {"year": "1999", "event": "Brazil wins on home soil"},
          {"year": "2015", "event": "Chile's golden generation emerges"},
          {"year": "2021", "event": "Messi wins first international trophy"},
        ];
      case "AFCON":
        return [
          {"year": "1957", "event": "First Africa Cup of Nations"},
          {"year": "1974", "event": "Zaire makes World Cup history"},
          {"year": "1996", "event": "South Africa hosts and wins"},
          {"year": "2012", "event": "Zambia's miracle triumph"},
          {"year": "2019", "event": "Algeria's dominant campaign"},
        ];
      case "Asian Cup":
        return [
          {"year": "1956", "event": "First Asian Cup held"},
          {"year": "1992", "event": "Japan begins their dominance"},
          {"year": "2007", "event": "Iraq's miracle victory"},
          {"year": "2015", "event": "Australia wins first title"},
          {"year": "2019", "event": "Qatar hosts and triumphs"},
        ];
      default:
        return [];
    }
  }
}
