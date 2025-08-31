import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:space_explorer/frontScreen.dart';
import 'package:space_explorer/dwarfplanets.dart';
import 'package:space_explorer/galaxies.dart';
import 'package:space_explorer/nebulae.dart';
import 'package:space_explorer/planets.dart';
import 'package:space_explorer/search.dart';
import 'package:space_explorer/events.dart';
import 'package:space_explorer/quiz.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:space_explorer/screens/iss_tracker.dart';
import 'package:space_explorer/screens/apod_screens.dart';
import 'package:space_explorer/screens/launches_screen.dart';

void main() => runApp(
  ChangeNotifierProvider(
    create: (context) => AppState(),
    child: const Main(),
  ),
);

class AppState with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  bool _isLoggedIn = false;
  String _userName = '';
  final Set<String> _favorites = {};

  ThemeMode get themeMode => _themeMode;
  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  Set<String> get favorites => _favorites;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void login(String name) {
    _userName = name;
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _userName = '';
    _isLoggedIn = false;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }
    notifyListeners();
  }

  bool isFavorite(String id) {
    return _favorites.contains(id);
  }
}

class Main extends StatelessWidget {
  const Main({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: context.watch<AppState>().themeMode,
      home: const FirstScreen(),
    );
  }
}

class SpaceExplorer extends StatelessWidget {
  const SpaceExplorer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: context.watch<AppState>().themeMode,
      home: const HomeScreen(userName: ''),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final String userName;
  const HomeScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      bottomNavigationBar: const CustomBottomNavigationBar(),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/space_bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 200.0,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                title: const Text(
                  'Space Explorer',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                background: ShaderMask(
                  shaderCallback: (rect) {
                    return const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black, Colors.transparent],
                    ).createShader(Rect.fromLTRB(0, 0, rect.width, rect.height));
                  },
                  blendMode: BlendMode.dstIn,
                  child: Image.asset(
                    'assets/nebulae.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildCategoryCard(
                      context,
                      title: 'Observable Universe',
                      description: 'Explore galaxies, stars, and cosmic phenomena',
                      icon: Icons.public,
                      color: Colors.blue,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ObservableUniverse()),
                      ),
                    ),
                    _buildCategoryCard(
                      context,
                      title: 'Dark Matter & Energy',
                      description: 'Learn about the invisible forces shaping our universe',
                      icon: Icons.blur_on,
                      color: Colors.purple,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const DarkEnergy()),
                      ),
                    ),
                    _buildCategoryCard(
                      context,
                      title: 'Normal Matter',
                      description: 'Explore the building blocks of our universe',
                      icon: Icons.language,
                      color: Colors.green,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const NormalMatter()),
                      ),
                    ),
                    _buildCategoryCard(
                      context,
                      title: 'Cosmic Evolution',
                      description: 'Journey through the history of the universe',
                      icon: Icons.bolt,
                      color: Colors.orange,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CosmicEvolution()),
                      ),
                    ),
                    _buildCategoryCard(
                      context,
                      title: 'Extragalactic Space',
                      description: 'Discover what lies beyond our galaxy',
                      icon: Icons.cloud,
                      color: Colors.teal,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ExtragalacticSpace()),
                      ),
                    ),
                    _buildCategoryCard(
                      context,
                      title: 'Cosmological Mysteries',
                      description: 'Unravel the unsolved puzzles of the cosmos',
                      icon: Icons.psychology,
                      color: Colors.red,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CosmologicalMysteries()),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({super.key});

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen(userName: '')),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ProfileScreen()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => FeedbackScreen()),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SearchScreen()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Theme.of(context).cardColor,
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: Colors.grey,
      onTap: (index) => _onItemTapped(context, index),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
          activeIcon: Icon(Icons.home_filled),
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_3_rounded),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat_bubble_outline),
          activeIcon: Icon(Icons.chat),
          label: 'Feedback',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          activeIcon: Icon(Icons.search),
          label: 'Search',
        ),
      ],
    );
  }
}

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/nebulae.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: ListView(
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.transparent,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.public,
                    size: 40,
                    color: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Space Explorer',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.white),
              title: const Text('About Us', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.chat, color: Colors.white),
              title: const Text('Contact Info', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ContactInfo()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.policy, color: Colors.white),
              title: const Text('Terms And Conditions', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Terms()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.brightness_1, color: Colors.white),
              title: const Text('Change Theme', style: TextStyle(color: Colors.white)),
              onTap: () => context.read<AppState>().toggleTheme(),
            ),
            ListTile(
              leading: const Icon(Icons.event, color: Colors.white),
              title: const Text('Astronomical Events', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EventsCalendar()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.quiz, color: Colors.white),
              title: const Text('Space Quiz', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SpaceQuiz()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.image, color: Colors.white),
              title: const Text('Space Image of Day', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const APODScreen()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.satellite, color: Colors.white),
              title: const Text('ISS Tracker', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ISSTrackerScreen()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.rocket_launch, color: Colors.white),
              title: const Text('Upcoming Launches', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LaunchesScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ObservableUniverse extends StatelessWidget {
  const ObservableUniverse({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Observable Universe'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Explore the Observable Universe',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Galaxies()),
                          );
                        },
                        child: const Text('Galaxies'),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Planets()),
                          );
                        },
                        child: const Text('Planets'),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => DwarfPlanets()),
                          );
                        },
                        child: const Text('Dwarf Planets'),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Nebulae()),
                          );
                        },
                        child: const Text('Nebulae'),
                      ),
                    ],
                  ),
                ),
              ),

              const Text(
                'Size and Structure',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'The observable universe is the portion of the entire universe that we can see or observe from Earth. It is about 93 billion light-years in diameter.',
              ),
              const SizedBox(height: 16),
              const Text(
                'Galaxies and Stars',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'It contains billions of galaxies, each with billions of stars. The Milky Way is our galaxy.',
              ),
              const SizedBox(height: 16),
              const Text(
                'Cosmic Microwave Background (CMB)',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'The CMB is the leftover radiation from the Big Bang, providing a snapshot of the early universe.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DarkEnergy extends StatelessWidget {
  const DarkEnergy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dark Matter and Dark Energy'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dark Matter',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Image(image: AssetImage('assets/dm.jpg'),),
              Text(
                'A type of matter that doesn\'t emit light or energy, making it invisible. It makes up about 27% of the universe\'s mass and helps hold galaxies together.',
              ),
              SizedBox(height: 16),
              Text(
                'Evidence of Dark Matter',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              SizedBox(height: 8),
              Text(
                'Galaxy Rotation Curves',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),SizedBox(height: 8),
              Text(
                'Observations of spiral galaxies show that the outer regions rotate much faster than expected based on the visible matter alone. This suggests the presence of an unseen mass providing the additional gravitational pull.Gravitational Lensing: Light from distant objects is bent when it passes near massive objects (like clusters of galaxies), a phenomenon called gravitational lensing. The amount of bending suggests more mass than what is visible.Cosmic Microwave Background (CMB): Fluctuations in the CMB provide evidence for the amount of dark matter needed to explain the large-scale structure of the universe.',
              ),
              SizedBox(height: 16),
              Text('Nature of Dark Matter',style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              SizedBox(height: 8,),
              Text(
                'Dark matter is thought to be composed of non-baryonic particles, meaning it is not made of protons, neutrons, and electrons like ordinary matter.Leading candidates include WIMPs (Weakly Interacting Massive Particles), axions, and sterile neutrinos.Despite extensive searches, dark matter particles have not yet been directly detected.',
              ),
              SizedBox(height: 16),
              Text(
                'Dark Energy',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Image(image: AssetImage('assets/de.jpg'),),
              Text(
                'An unknown force driving the acceleration of the universe\'s expansion, making up about 68% of the universe.',
              ),
              SizedBox(height: 16),
              Text(
                'Evidence for Dark Energy:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Image(image: AssetImage('assets/de1.jpeg'),),
              Text(
                'Accelerating Universe: Observations of distant supernovae in the late 1990s revealed that the expansion of the universe is accelerating, contrary to the expectation that it should be slowing down due to gravity.Cosmic Microwave Background (CMB): The CMB data, combined with other observations like galaxy distribution, indicate the presence of a large amount of dark energy.Large Scale Structure: The distribution and formation of galaxies over time also point to the influence of dark energy.', ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class NormalMatter extends StatelessWidget {
  const NormalMatter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Normal Matter'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Normal matter—also known as baryonic matter—refers to the matter that makes up all the visible structures in the universe, including stars, planets, and living organisms. It is the type of matter that interacts with electromagnetic forces, allowing it to emit, absorb, and reflect light, making it observable through telescopes and other instruments. ',
              ),
              SizedBox(height: 16),
              Image(image: AssetImage('assets/n2.jpeg'),),
              Text(
                'Components of Normal Matter',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Atoms and Molecules',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Image(image: AssetImage('assets/n1.jpeg'),),
              Text(
                  'The fundamental building blocks of normal matter, consisting of a nucleus (made of protons and neutrons) surrounded by electrons.Atoms combine to form molecules, which are the basis of all chemical compounds and life forms.'
              ),
              SizedBox(height: 16),
              Text(
                'Sub Atomic Particles',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Protons and Neutrons',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                  'These are baryons, hence the term "baryonic matter." Protons have a positive charge, while neutrons are neutral. Both are found in the nucleus of an atom.'
              ),
              SizedBox(height: 16),
              Text(
                'Electrons',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                  'Negatively charged particles that orbit the nucleus. Their arrangement determines an atom\'s chemical properties.'
              ),
              SizedBox(height: 16),
              Text(
                'Quarks',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                  'Fundamental particles that make up protons and neutrons, held together by the strong nuclear force.'
              ),
              SizedBox(height: 16),
              Text(
                'Ions',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('Atoms or molecules that have lost or gained one or more electrons, resulting in a positive or negative charge.Ions are common in plasma, the most abundant form of matter in the universe, found in stars and interstellar space.'),
              Text(
                'Forms of Normal Matter',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Planets and Solar Systems',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Planets orbit stars, forming solar systems. Our solar system is part of the Milky Way galaxy.',
              ),Image(image: AssetImage('assets/n3.jpeg'),),
              SizedBox(height: 16),
              Text(
                'Stars and Stellar Objects',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                  'Stars are massive collections of normal matter undergoing nuclear fusion, converting hydrogen into helium and releasing energy in the form of light and heat.Other stellar objects include white dwarfs, neutron stars, and black holes, all composed of normal matter in different states.'
              ),
              SizedBox(height: 16),
              Text(
                'Gas And Dust',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                  'Interstellar space is filled with clouds of gas (mostly hydrogen and helium) and dust particles, which are the raw materials for star formation.'
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class CosmicEvolution extends StatelessWidget {
  const CosmicEvolution({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cosmic Evolution'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Big Bang',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Image(image: AssetImage('assets/r1.jpeg'),),
              Text(
                'The universe began around 13.8 billion years ago with the Big Bang, an immense explosion that created all space, time, and matter.',
              ),
              SizedBox(height: 16),
              Text(
                'Expansion of the Universe',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Image(image: AssetImage('assets/cosmic.jpeg'),),
              Text(
                'Since the Big Bang, the universe has been expanding, leading to the current distribution of galaxies and matter.',
              ),
              SizedBox(height: 16),
              Text(
                'Stellar Evolution',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Stars form from gas and dust, live for millions to billions of years, and end their lives in supernovae or by becoming white dwarfs, neutron stars, or black holes.',
              ),Text(
                'Formation of the First Stars and Galaxies (a few hundred million years after the Big Bang)',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                  'Gravity caused gas to collapse into the first stars (Population III stars), which were massive and short-lived.These stars began nuclear fusion, creating heavier elements and releasing light, ending the Dark Ages.Small galaxies formed and began to merge, leading to the formation of larger galaxies.'
              ),
              SizedBox(height: 16),
              Text(
                ' Reionization (about 1 billion years after the Big Bang)',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                  'The light from the first stars and galaxies ionized the surrounding hydrogen, making the universe transparent again.The process of reionization continued over hundreds of millions of years, gradually ionizing the entire universe.'
              ),
              SizedBox(height: 16),
              Text(
                ' Formation of Large-Scale Structures (2-3 billion years after the Big Bang)',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                  'Galaxies clustered together under gravity to form groups, clusters, and super clusters, shaping the large-scale structure of the universe.Dark matter played a significant role in this process by providing the gravitational scaffolding for galaxy formation.'
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExtragalacticSpace extends StatelessWidget {
  const ExtragalacticSpace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Extragalactic Space'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Intergalactic Medium',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'The space between galaxies is filled with a thin, hot gas known as the intergalactic medium. This gas is composed primarily of hydrogen and helium and is extremely diffuse.',
              ),
              SizedBox(height: 16),
              Text(
                'Galaxy Clusters',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Galaxies group together to form clusters and super clusters, linked by gravity. These structures are some of the largest in the universe, containing thousands of galaxies bound together by gravity.',
              ),SizedBox(height: 16),
              Image(image: AssetImage('assets/e2.jpg'),),
              Text(
                ' Extragalactic Phenomena',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),SizedBox(height: 8),
              Image(image: AssetImage('assets/e1.jpeg')),
              Text('Quasars are extremely bright and distant objects powered by supermassive black holes at the centers of galaxies. They emit enormous amounts of energy as the black hole accretes matter.AGNs include quasars but also other types of luminous phenomena in galaxies where the central black hole is actively feeding.'),
              SizedBox(height: 16),

              Text(
                'Extragalactic Space and Cosmology',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),SizedBox(height: 8),
              Image(image: AssetImage('assets/e3.jpeg')),
              Text('Extragalactic space is crucial for understanding dark matter, which is inferred from the gravitational effects on galaxies and clusters, and dark energy, which drives the accelerated expansion of the universe.The Expanding Universe:Observations of extragalactic space provide evidence for the expanding universe, initially discovered through the redshift of galaxies. The study of this expansion has led to the understanding that the universe began with the Big Bang and is currently accelerating due to dark energy.'),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class CosmologicalMysteries extends StatelessWidget {
  const CosmologicalMysteries({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cosmological Mysteries'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Black Holes',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Image(image: AssetImage('images/c1.jpeg')),
              Text(
                'Black holes are regions of space where gravity is so strong that nothing, not even light, can escape. They are formed from the remnants of massive stars that have collapsed under their own gravity.',
              ),
              SizedBox(height: 16),
              Text(
                'Dark Flow',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Dark Flow is an unexplained large-scale motion of galaxy clusters that cannot be accounted for by the known distribution of matter in the observable universe. It suggests that something outside the observable universe might be influencing them.',
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class Terms extends StatelessWidget {
  const Terms({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms and Conditions',style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.black,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/h.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Terms and Conditions',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Welcome to Space Explorer!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'By accessing and using our app, you agree to the following terms and conditions:',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '1. General',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Space Explorer is a space exploration app that provides information about galaxies, planets, nebulae, and more. The content provided is for educational and informational purposes only.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '2. Use of the App',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'You agree to use Space Explorer only for lawful purposes and in a way that does not infringe the rights of others or restrict their use of the app. Any unauthorized use of the app may give rise to a claim for damages and/or be a criminal offense.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '3. Content Ownership',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'All content, including images, text, and videos, is owned by Space Explorer or its content creators unless otherwise stated. You may not reproduce, distribute, or exploit the content for commercial purposes without express permission.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '4. Disclaimer',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'The information provided in Space Explorer is for general knowledge and does not constitute professional advice. We make no warranties or representations about the accuracy or completeness of the content.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '5. Changes to the Terms',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Space Explorer reserves the right to modify these terms and conditions at any time. Changes will be effective immediately upon posting the revised terms in the app.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Thank you for using Space Explorer!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                    ),
                    child: const Text('Accept and Continue',style: TextStyle(color: Colors.black)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Information',style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/h.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Get in Touch',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              _buildContactItem(
                context,
                icon: Icons.email,
                title: 'Email Us',
                subtitle: 'varu9901@gmail.com',
                onTap: () => _launchURL('mailto:varu9901@gmail.com'),
              ),
              const Divider(color: Colors.white),
              _buildContactItem(
                context,
                icon: Icons.phone,
                title: 'Call Us',
                subtitle: '+91 6363427278',
                onTap: () => _launchURL('tel:+6363427278'),
              ),
              const Divider(color: Colors.white),
              _buildContactItem(
                context,
                icon: Icons.location_on,
                title: 'Visit Us',
                subtitle: '123 Space Street, Galaxy Town, Universe',
                onTap: () => _launchURL('https://www.google.com/maps/search/?api=1&query=123+Space+Street,+Galaxy+Town,+Universe'),
              ),
              const Divider(color: Colors.white),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                  ),
                  child: const Text('Back'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactItem(BuildContext context,
      {required IconData icon, required String title, required String subtitle, required Function onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.white, size: 30),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white70,
        ),
      ),
      onTap: () => onTap(),
    );
  }

  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage('assets/user_avatar.jpg'),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Astronomy Enthusiast',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text('Member since 2023'),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _buildStatItem('12', 'Favorites'),
                              _buildStatItem('24', 'Viewed'),
                              _buildStatItem('3', 'Events'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Your Favorites',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Consumer<AppState>(
              builder: (context, appState, child) {
                if (appState.favorites.isEmpty) {
                  return const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('No favorites yet. Start exploring!'),
                    ),
                  );
                }
                return Column(
                  children: [
                    // Display favorite items
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            const Text(
              'Settings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.color_lens),
                    title: const Text('Appearance'),
                    trailing: Switch(
                      value: context.watch<AppState>().themeMode == ThemeMode.dark,
                      onChanged: (value) {
                        context.read<AppState>().toggleTheme();
                      },
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.language),
                    title: const Text('Language'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // Open language settings
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.notifications),
                    title: const Text('Notifications'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // Open notification settings
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Developers',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildDeveloperCard(
                      'Varun S',
                      'Flutter Developer',
                      'Banglore, India',
                      'assets/varun.jpg',
                    ),
                    const Divider(),
                    _buildDeveloperCard(
                      'Sushant Mandla',
                      'Flutter Developer',
                      'Banglore, India',
                      'assets/sushant.jpg',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen(userName: '')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildDeveloperCard(String name, String role, String location, String imagePath) {
    return Row(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage(imagePath),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(role),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(location, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  _FeedbackScreenState createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  double _rating = 0.0;
  final TextEditingController _feedbackController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/h.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'How was your journey?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: _buildStarRating(),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _feedbackController,
              maxLines: 4,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Describe your experience among the stars...',
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.black54,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                String feedback = _feedbackController.text;
                print('Rating: $_rating');
                print('Feedback: $feedback');
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Thank you for your feedback!'))
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.tealAccent[700],
              ),
              child: const Text(
                'Submit Feedback',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen(userName: '')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
                child: const Text('Back to Home', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStarRating() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(
            index < _rating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 40,
          ),
          onPressed: () {
            setState(() {
              _rating = index + 1.0;
            });
          },
        );
      }),
    );
  }
}