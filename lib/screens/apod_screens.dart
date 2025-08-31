// screens/apod_screen.dart
import 'package:flutter/material.dart';
import 'package:space_explorer/services/space_api_service.dart';

class APODScreen extends StatefulWidget {
  const APODScreen({super.key});

  @override
  _APODScreenState createState() => _APODScreenState();
}

class _APODScreenState extends State<APODScreen> {
  Map<String, dynamic>? _apodData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchAPOD();
  }

  Future<void> _fetchAPOD() async {
    try {
      final data = await SpaceApiService.getAstronomyPictureOfTheDay();
      setState(() {
        _apodData = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Astronomy Picture of the Day')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _apodData == null
          ? const Center(child: Text('Failed to load image'))
          : SingleChildScrollView(
        child: Column(
          children: [
            Image.network(_apodData!['url']),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _apodData!['title'],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _apodData!['explanation'],
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Copyright: ${_apodData!['copyright'] ?? 'Public Domain'}',
                    style: const TextStyle(
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}