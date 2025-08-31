// screens/iss_tracker.dart
import 'package:flutter/material.dart';
import 'package:space_explorer/services/space_api_service.dart';

class ISSTrackerScreen extends StatefulWidget {
  const ISSTrackerScreen({super.key});

  @override
  _ISSTrackerScreenState createState() => _ISSTrackerScreenState();
}

class _ISSTrackerScreenState extends State<ISSTrackerScreen> {
  Map<String, dynamic>? _issData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchISSLocation();
    // Update location every 5 seconds
    Future.delayed(const Duration(seconds: 5), _fetchISSLocation);
  }

  Future<void> _fetchISSLocation() async {
    try {
      final data = await SpaceApiService.getISSLocation();
      setState(() {
        _issData = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ISS Tracker')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _issData == null
          ? const Center(child: Text('Failed to load ISS data'))
          : Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.satellite_alt, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              'International Space Station',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'Latitude: ${_issData!['iss_position']['latitude']}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Longitude: ${_issData!['iss_position']['longitude']}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(
              'Timestamp: ${DateTime.fromMillisecondsSinceEpoch(_issData!['timestamp'] * 1000)}',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _fetchISSLocation,
              child: const Text('Refresh Location'),
            ),
          ],
        ),
      ),
    );
  }
}