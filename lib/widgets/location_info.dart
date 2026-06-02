import 'package:flutter/material.dart';

class LocationInfo extends StatelessWidget {
  final String latitude;
  final String longitude;

  const LocationInfo({
    super.key,
    required this.latitude,
    required this.longitude,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.location_on,
              size: 60,
              color: Colors.blue,
            ),

            const SizedBox(height: 10),

            Text(
              "Latitude: $latitude",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Longitude: $longitude",
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}