import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:space_explorer/main.dart';
import 'package:space_explorer/ar_view.dart';

class Planets extends StatelessWidget {
  const Planets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: const Text(
          'Planets',
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/space_bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const Text(
                    'Planets are celestial bodies that orbit a star, like our Sun, and are massive enough to be rounded by their gravity but not so massive as to initiate nuclear fusion. In our solar system, there are eight recognized planets: Mercury, Venus, Earth, Mars, Jupiter, Saturn, Uranus, and Neptune.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildPlanetButton(
                    context,
                    'SUN',
                    Colors.white,
                    Colors.orangeAccent,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const sun()),
                    ),
                  ),
                  _buildPlanetButton(
                    context,
                    'MERCURY',
                    Colors.white,
                    Colors.grey,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const mercury()),
                    ),
                  ),
                  _buildPlanetButton(
                    context,
                    'VENUS',
                    Colors.white,
                    Colors.pinkAccent,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const venus()),
                    ),
                  ),
                  _buildPlanetButton(
                    context,
                    'EARTH',
                    Colors.white,
                    Colors.blueAccent,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const earth()),
                    ),
                  ),
                  _buildPlanetButton(
                    context,
                    'MARS',
                    Colors.white,
                    Colors.redAccent,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const mars()),
                    ),
                  ),
                  _buildPlanetButton(
                    context,
                    'JUPITER',
                    Colors.white,
                    Colors.brown,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const jupiter()),
                    ),
                  ),
                  _buildPlanetButton(
                    context,
                    'SATURN',
                    Colors.white,
                    Colors.amber,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const saturn()),
                    ),
                  ),
                  _buildPlanetButton(
                    context,
                    'URANUS',
                    Colors.white,
                    Colors.cyan,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const uranus()),
                    ),
                  ),
                  _buildPlanetButton(
                    context,
                    'NEPTUNE',
                    Colors.white,
                    Colors.indigo,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const neptune()),
                    ),
                  ),
                  _buildPlanetButton(
                    context,
                    'PLUTO',
                    Colors.white,
                    Colors.deepPurpleAccent,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const pluto()),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                ARView(celestialObject: 'Solar System')),
                      );
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.view_in_ar),
                        SizedBox(width: 8),
                        Text('View in AR'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlanetButton(
      BuildContext context,
      String text,
      Color color1,
      Color color2,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 70,
        width: 160,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(colors: [color1, color2]),
          boxShadow: [
            BoxShadow(
              color: color1.withOpacity(0.6),
              spreadRadius: 1,
              blurRadius: 16,
              offset: const Offset(-8, 0),
            ),
            BoxShadow(
              color: color2.withOpacity(0.6),
              spreadRadius: 1,
              blurRadius: 16,
              offset: const Offset(-8, 0),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

// Template planet detail widget
class PlanetDetail extends StatelessWidget {
  final String name;
  final Color appBarColor;
  final List<String> images;
  final List<List<String>> facts;
  final List<Map<String, String>> sections;

  const PlanetDetail({
    super.key,
    required this.name,
    required this.appBarColor,
    required this.images,
    required this.facts,
    required this.sections,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor,
        actions: [
          Consumer<AppState>(
            builder: (context, appState, child) {
              return IconButton(
                icon: Icon(
                  appState.isFavorite(name.toLowerCase())
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.white,
                ),
                onPressed: () => appState.toggleFavorite(name.toLowerCase()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.view_in_ar, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ARView(celestialObject: name),
                ),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0A0E21), Color(0xFF1D1E33)],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: PageView.builder(
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return Image.asset(
                    images[index],
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          name.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildDataTable(),
                      const SizedBox(height: 16),
                      ...sections.map((s) => _buildExpandableSection(
                          title: s['title']!, content: s['content']!)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(2),
          1: FlexColumnWidth(3),
        },
        children: facts
            .map(
              (row) => TableRow(
            children: [
              Text(row[0],
                  style: const TextStyle(color: Colors.white70)),
              Text(row[1], style: const TextStyle(color: Colors.white)),
            ],
          ),
        )
            .toList(),
      ),
    );
  }

  Widget _buildExpandableSection(
      {required String title, required String content}) {
    return ExpansionTile(
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            content,
            style: const TextStyle(color: Colors.white70),
          ),
        ),
      ],
    );
  }
}

// Now define each planet with its facts/descriptions from your file
// class sun extends StatelessWidget {
//   const sun({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return PlanetDetail(
//       name: 'Sun',
//       appBarColor: Colors.orangeAccent,
//       images: ['assets/sun_1.jpg', 'assets/sun_2.jpg', 'assets/sun_3.jpg'],
//       facts: [
//         ['EQUATORIAL DIAMETER', '865,374 MI'],
//         ['MASS', '1.99 x 10³⁰ kg'],
//       ],
//       sections: [
//         {
//           'title': 'COMPOSITION',
//           'content':
//           'Roughly three-quarters of the Sun\'s mass is hydrogen, with the rest mostly helium. Only 1.69% of the Sun is made up of heavier elements like carbon, iron, neon and oxygen.'
//         },
//         {
//           'title': 'DISTANCE',
//           'content':
//           'The mean distance of the Sun from the Earth is approximately 149.6 million kilometres (1 AU). On average, it takes light from the Sun about 8 minutes and 19 seconds to reach the Earth.'
//         },
//       ],
//     );
//   }
// }

// ---------------- SUN ----------------

class sun extends StatelessWidget {
  const sun({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Sun',
      appBarColor: Colors.orangeAccent,
      images: ['assets/sun1.jpg', 'assets/sun2.jpg', 'assets/sun3.jpg'],
      facts: [
        ['Equatorial Diameter', '1,392,700 km'],
        ['Mass', '1.989 × 10^30 kg'],
        ['Surface Temperature', '5,500 °C'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'The Sun is the star at the center of the Solar System. It is a nearly perfect sphere of hot plasma and is by far the most important source of energy for life on Earth.'
        },
        {
          'title': 'Interesting Fact',
          'content':
          'Light from the Sun takes about 8 minutes and 20 seconds to reach Earth.'
        },
      ],
    );
  }
}

// ---------------- MERCURY ----------------
class mercury extends StatelessWidget {
  const mercury({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Mercury',
      appBarColor: Colors.grey,
      images: ['assets/mercury1.jpg', 'assets/mercury2.jpg'],
      facts: [
        ['Equatorial Diameter', '4,879 km'],
        ['Mass', '3.30 × 10^23 kg'],
        ['Moons', 'None'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'Mercury is the smallest planet in the Solar System and the closest to the Sun. It has a very thin atmosphere and experiences extreme temperature variations.'
        },
        {
          'title': 'Surface',
          'content':
          'The surface of Mercury is heavily cratered, resembling Earth’s Moon.'
        },
      ],
    );
  }
}

// ---------------- VENUS ----------------
class venus extends StatelessWidget {
  const venus({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Venus',
      appBarColor: Colors.pinkAccent,
      images: ['assets/venus1.jpg', 'assets/venus2.jpg'],
      facts: [
        ['Equatorial Diameter', '12,104 km'],
        ['Mass', '4.87 × 10^24 kg'],
        ['Moons', 'None'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'Venus is the second planet from the Sun and is often called Earth’s twin due to its similar size and composition. However, its atmosphere is extremely dense and hot.'
        },
        {
          'title': 'Atmosphere',
          'content':
          'The thick carbon dioxide atmosphere traps heat, making Venus the hottest planet in the Solar System.'
        },
      ],
    );
  }
}

// ---------------- EARTH ----------------
class earth extends StatelessWidget {
  const earth({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Earth',
      appBarColor: Colors.blueAccent,
      images: ['assets/earth1.jpg', 'assets/earth2.jpg', 'assets/earth3.jpg'],
      facts: [
        ['Equatorial Diameter', '12,742 km'],
        ['Mass', '5.97 × 10^24 kg'],
        ['Moons', '1 (The Moon)'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'Earth is the third planet from the Sun and the only known planet to harbor life. About 71% of Earth’s surface is covered with water.'
        },
        {
          'title': 'Atmosphere',
          'content':
          'Earth’s atmosphere is composed mainly of nitrogen and oxygen, protecting life by blocking harmful solar radiation and reducing temperature extremes.'
        },
      ],
    );
  }
}

// ---------------- MARS ----------------
class mars extends StatelessWidget {
  const mars({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Mars',
      appBarColor: Colors.redAccent,
      images: ['assets/mars1.jpg', 'assets/mars2.jpg'],
      facts: [
        ['Equatorial Diameter', '6,779 km'],
        ['Mass', '6.42 × 10^23 kg'],
        ['Moons', '2 (Phobos & Deimos)'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'Mars is the fourth planet from the Sun and is often called the “Red Planet” due to its reddish appearance caused by iron oxide on its surface.'
        },
        {
          'title': 'Surface',
          'content':
          'Mars hosts the tallest volcano in the Solar System, Olympus Mons, and the deepest canyon, Valles Marineris.'
        },
      ],
    );
  }
}

// ---------------- JUPITER ----------------
class jupiter extends StatelessWidget {
  const jupiter({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Jupiter',
      appBarColor: Colors.brown,
      images: ['assets/jupiter1.jpg', 'assets/jupiter2.jpg'],
      facts: [
        ['Equatorial Diameter', '142,984 km'],
        ['Mass', '1.90 × 10^27 kg'],
        ['Moons', '79'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'Jupiter is the largest planet in the Solar System and is known for its Great Red Spot, a giant storm that has raged for centuries.'
        },
        {
          'title': 'Composition',
          'content':
          'Jupiter is a gas giant primarily composed of hydrogen and helium, lacking a solid surface.'
        },
      ],
    );
  }
}

// ---------------- SATURN ----------------
class saturn extends StatelessWidget {
  const saturn({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Saturn',
      appBarColor: Colors.amber,
      images: ['assets/saturn1.jpg', 'assets/saturn2.jpg'],
      facts: [
        ['Equatorial Diameter', '120,536 km'],
        ['Mass', '5.68 × 10^26 kg'],
        ['Moons', '82'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'Saturn is the sixth planet from the Sun and is famous for its beautiful ring system, which is made of ice and rock particles.'
        },
        {
          'title': 'Rings',
          'content':
          'Saturn’s rings are the most extensive and complex in the Solar System, stretching hundreds of thousands of kilometers wide but only a few meters thick.'
        },
      ],
    );
  }
}

// ---------------- URANUS ----------------
class uranus extends StatelessWidget {
  const uranus({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Uranus',
      appBarColor: Colors.lightBlue,
      images: ['assets/uranus1.jpg', 'assets/uranus2.jpg'],
      facts: [
        ['Equatorial Diameter', '51,118 km'],
        ['Mass', '8.68 × 10^25 kg'],
        ['Moons', '27'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'Uranus is the seventh planet from the Sun and has a unique tilt, rotating on its side relative to the other planets.'
        },
        {
          'title': 'Atmosphere',
          'content':
          'Its atmosphere is mostly hydrogen, helium, and methane, which gives it a pale blue color.'
        },
      ],
    );
  }
}

// ---------------- NEPTUNE ----------------
class neptune extends StatelessWidget {
  const neptune({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Neptune',
      appBarColor: Colors.indigo,
      images: ['assets/neptune1.jpg', 'assets/neptune2.jpg'],
      facts: [
        ['Equatorial Diameter', '49,528 km'],
        ['Mass', '1.02 × 10^26 kg'],
        ['Moons', '14'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'Neptune is the eighth and farthest known planet from the Sun. It is known for its strong winds and dark storms.'
        },
        {
          'title': 'Interesting Fact',
          'content':
          'A year on Neptune lasts 165 Earth years.'
        },
      ],
    );
  }
}

// ---------------- PLUTO (Dwarf Planet) ----
class pluto extends StatelessWidget {
  const pluto({super.key});
  @override
  Widget build(BuildContext context) {
    return PlanetDetail(
      name: 'Pluto',
      appBarColor: Colors.deepPurple,
      images: ['assets/pluto1.jpg', 'assets/pluto2.jpg'],
      facts: [
        ['Equatorial Diameter', '2,377 km'],
        ['Mass', '1.31 × 10^22 kg'],
        ['Moons', '5 (including Charon)'],
      ],
      sections: [
        {
          'title': 'Overview',
          'content':
          'Pluto is a dwarf planet in the Kuiper Belt. Once considered the ninth planet, it was reclassified in 2006 by the International Astronomical Union.'
        },
        {
          'title': 'Surface',
          'content':
          'Pluto has a rocky core surrounded by ice and is covered with mountains, valleys, and plains.'
        },
      ],
    );
  }
}

