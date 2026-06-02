import 'package:geolocator/geolocator.dart';
import '../models/gps_data.dart';

class GpsService {
  Future<GpsData> getLocation() async {
    print("======================================");
    print("📡 GPS TRACKER SYSTEM");
    print("======================================");
    print("🔄 Checking GPS service...");

    bool serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      print("❌ GPS Service Disabled");
      print("======================================");

      throw Exception("GPS is turned off.");
    }

    print("✅ GPS Service Enabled");
    print("🔐 Checking location permission...");

    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      print("⚠ Permission not granted");
      print("📨 Requesting permission...");

      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      print("❌ Permission Denied");
      print("======================================");

      throw Exception("Location permission denied.");
    }

    if (permission == LocationPermission.deniedForever) {
      print("❌ Permission Permanently Denied");
      print("======================================");

      throw Exception(
        "Location permission permanently denied.",
      );
    }

    print("✅ Permission Granted");
    print("📍 Retrieving coordinates...");

    Position position =
        await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    print("======================================");
    print("✅ LOCATION SUCCESSFULLY RETRIEVED");
    print("📍 Latitude : ${position.latitude}");
    print("📍 Longitude: ${position.longitude}");
    print("🛰 Accuracy : ${position.accuracy} meters");
    print("⏰ Timestamp: ${position.timestamp}");
    print("======================================");

    return GpsData(
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }
}