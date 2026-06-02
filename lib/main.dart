import 'package:flutter/material.dart';
import 'screens/gps_screen.dart';

void main() {
  runApp(const GPSApplication());
}

class GPSApplication extends StatelessWidget {
  const GPSApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GPS Tracker',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const GpsScreen(),
    );
  }
}