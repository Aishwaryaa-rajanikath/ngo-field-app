import 'package:flutter/material.dart';
import '../../core/constants/strings.dart';

class GpsTracking extends StatefulWidget {
  const GpsTracking({super.key});

  @override
  State<GpsTracking> createState() => _GpsTrackingState();
}

class _GpsTrackingState extends State<GpsTracking> {
  bool _isTracking = false;
  String _currentLocation = 'Location not available';

  void _toggleTracking() {
    setState(() {
      _isTracking = !_isTracking;
      if (_isTracking) {
        _currentLocation = 'Tracking location...';
        // Here you would start GPS tracking
        _simulateLocationUpdate();
      } else {
        _currentLocation = 'Location tracking stopped';
      }
    });
  }

  void _simulateLocationUpdate() {
    if (_isTracking) {
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted && _isTracking) {
          setState(() {
            _currentLocation = 'Lat: 12.9716, Lng: 77.5946';
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GPS Tracking'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Location Tracking',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _isTracking ? Icons.location_on : Icons.location_off,
                          color: _isTracking ? Colors.green : Colors.red,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _isTracking ? 'Tracking Active' : 'Tracking Inactive',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: _isTracking ? Colors.green : Colors.red,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Current Location:',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _currentLocation,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _toggleTracking,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isTracking ? Colors.red : Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  _isTracking ? 'Stop Tracking' : 'Start Tracking',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}