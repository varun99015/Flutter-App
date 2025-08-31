import 'package:flutter/material.dart';
import 'package:space_explorer/services/space_api_service.dart';

class LaunchesScreen extends StatefulWidget {
  const LaunchesScreen({super.key});

  @override
  _LaunchesScreenState createState() => _LaunchesScreenState();
}

class _LaunchesScreenState extends State<LaunchesScreen> {
  List<dynamic> _launches = [];
  bool _isLoading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _fetchLaunches();
  }

  Future<void> _fetchLaunches() async {
    try {
      final launches = await SpaceApiService.getUpcomingLaunches();
      setState(() {
        _launches = launches;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load launch data: $e';
        _isLoading = false;
      });
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Upcoming Launches',
          style: TextStyle(
            fontFamily: 'Orbitron',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error.isNotEmpty
          ? Center(
        child: Text(
          _error,
          style: const TextStyle(color: Colors.white),
          textAlign: TextAlign.center,
        ),
      )
          : _launches.isEmpty
          ? const Center(
        child: Text(
          'No upcoming launches',
          style: TextStyle(color: Colors.white),
        ),
      )
          : ListView.builder(
        itemCount: _launches.length,
        itemBuilder: (context, index) {
          final launch = _launches[index];
          return Container(
            margin: const EdgeInsets.symmetric(
                vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF1D1F33),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.2),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: launch['links']?['patch']?['small'] != null
                  ? Image.network(
                launch['links']['patch']['small'],
                width: 50,
                height: 50,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.rocket,
                    size: 40, color: Colors.blue),
              )
                  : const Icon(Icons.rocket,
                  size: 40, color: Colors.blue),
              title: Text(
                launch['name'] ?? 'Unnamed Launch',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    _formatDate(launch['date_utc'] ?? ''),
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    launch['details'] ??
                        'No details available',
                    style: const TextStyle(color: Colors.white70),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios,
                  size: 16, color: Colors.white70),
              onTap: () {
                // You could add a detailed view here
                _showLaunchDetails(context, launch);
              },
            ),
          );
        },
      ),
    );
  }

  void _showLaunchDetails(BuildContext context, dynamic launch) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1D1F33),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[600],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                launch['name'] ?? 'Unnamed Launch',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              if (launch['date_utc'] != null)
                Text(
                  'Launch Date: ${_formatDate(launch['date_utc'])}',
                  style: const TextStyle(color: Colors.white70),
                ),
              const SizedBox(height: 8),
              if (launch['flight_number'] != null)
                Text(
                  'Flight Number: ${launch['flight_number']}',
                  style: const TextStyle(color: Colors.white70),
                ),
              const SizedBox(height: 16),
              if (launch['details'] != null)
                Text(
                  launch['details'],
                  style: const TextStyle(color: Colors.white70),
                ),
              const SizedBox(height: 16),
              if (launch['links']?['webcast'] != null)
                ElevatedButton(
                  onPressed: () {
                    // You could implement webcast opening here
                  },
                  child: const Text('Watch Webcast'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}