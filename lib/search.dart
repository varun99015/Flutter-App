import 'package:flutter/material.dart';
import 'package:space_explorer/dwarfplanets.dart';
import 'package:space_explorer/galaxies.dart';
import 'package:space_explorer/planets.dart';
import 'package:space_explorer/nebulae.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];

  final List<Map<String, dynamic>> _celestialObjects = [
    {
      'name': 'Pluto',
      'type': 'Dwarf Planet',
      'image': 'assets/pluto.jpg',
      'route': const Pluto(),
    },
    {
      'name': 'Ceres',
      'type': 'Dwarf Planet',
      'image': 'assets/ceres.jpg',
      'route': const ceres(),
    },
    {
      'name': 'Haumea',
      'type': 'Dwarf Planet',
      'image': 'assets/haumea.jpg',
      'route': const Haumea(),
    },
    {
      'name': 'Makemake',
      'type': 'Dwarf Planet',
      'image': 'assets/makemake.jpg',
      'route': const makemake(),
    },
    {
      'name': 'Milky Way',
      'type': 'Galaxy',
      'image': 'assets/milkyway.jpg',
      'route': const MilkyWay(),
    },
    {
      'name': 'Andromeda',
      'type': 'Galaxy',
      'image': 'assets/andromeda.jpg',
      'route': const Andromeda(),
    },
    {
      'name': 'Whirlpool',
      'type': 'Galaxy',
      'image': 'assets/whirlpool.jpeg',
      'route': const Whirlpool(),
    },
    {
      'name': 'Cigar',
      'type': 'Galaxy',
      'image': 'assets/cigar.jpg',
      'route': const Cigar(),
    },
    {
      'name': 'Bode\'s Galaxy',
      'type': 'Galaxy',
      'image': 'assets/bode.jpeg',
      'route': const Bodes(),
    },
    {
      'name': 'Backward Galaxy',
      'type': 'Galaxy',
      'image': 'assets/backward.jpg',
      'route': const Backward(),
    },
    {
      'name': 'Sun',
      'type': 'Star',
      'image': 'assets/sun.jpg',
      'route': const sun(),
    },
    {
      'name': 'Mercury',
      'type': 'Planet',
      'image': 'assets/mercury.jpg',
      'route': const mercury(),
    },
    {
      'name': 'Venus',
      'type': 'Planet',
      'image': 'assets/venus.jpg',
      'route': const venus(),
    },
    {
      'name': 'Earth',
      'type': 'Planet',
      'image': 'assets/earth.jpg',
      'route': const earth(),
    },
    {
      'name': 'Mars',
      'type': 'Planet',
      'image': 'assets/mars.jpg',
      'route': const mars(),
    },
    {
      'name': 'Jupiter',
      'type': 'Planet',
      'image': 'assets/jupiter.jpg',
      'route': const jupiter(),
    },
    {
      'name': 'Saturn',
      'type': 'Planet',
      'image': 'assets/saturn.jpg',
      'route': const saturn(),
    },
    {
      'name': 'Uranus',
      'type': 'Planet',
      'image': 'assets/uranus.jpg',
      'route': const uranus(),
    },
    {
      'name': 'Neptune',
      'type': 'Planet',
      'image': 'assets/neptune.jpg',
      'route': const neptune(),
    },
    {
      'name': 'Nebulae',
      'type': 'Cosmic Cloud',
      'image': 'assets/nebulae.jpg',
      'route': const Nebulae(),
    },
  ];

  void _search(String query) {
    setState(() {
      _searchResults = _celestialObjects.where((obj) {
        return obj['name'].toLowerCase().contains(query.toLowerCase()) ||
            obj['type'].toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search celestial objects...',
            border: InputBorder.none,
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                _search('');
              },
            ),
          ),
          onChanged: _search,
        ),
      ),
      body: _searchResults.isEmpty
          ? Center(
        child: Text(
          _searchController.text.isEmpty
              ? 'Search for planets, galaxies, and more'
              : 'No results found',
          style: const TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: _searchResults.length,
        itemBuilder: (context, index) {
          final obj = _searchResults[index];
          return ListTile(
            leading: Image.asset(
                obj['image'],
                width: 50,
                height: 50,
                fit: BoxFit.cover
            ),
            title: Text(obj['name']),
            subtitle: Text(obj['type']),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => obj['route']),
            ),
          );
        },
      ),
    );
  }
}