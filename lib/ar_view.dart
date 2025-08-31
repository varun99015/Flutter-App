import 'package:flutter/material.dart';

class ARView extends StatelessWidget {
  final String celestialObject;

  const ARView({super.key, required this.celestialObject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AR View: $celestialObject'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.view_in_ar,
              size: 100,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            Text(
              'Augmented Reality View for $celestialObject',
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'This feature would use ARKit/ARCore to display a 3D model\nof the celestial object in your environment',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Simulate AR functionality
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('AR feature would launch here'),
                      duration: Duration(seconds: 2),
                    )
                );
              },
              child: const Text('Launch AR Experience'),
            ),
          ],
        ),
      ),
    );
  }
}