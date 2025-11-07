import 'dart:math';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import '../model/station_model.dart';
import 'dart:convert';

class GeofenceService {
  static const API_BASE = 'https://<your-backend>'; // configure

  // fetch station list once and cache locally (implement persistence)
  static Future<List<Station>> getStations() async {
    final r = await http.get(Uri.parse('$API_BASE/stations'));
    if (r.statusCode == 200) {
      final list = jsonDecode(r.body) as List;
      return list.map((e) => Station.fromJson(e)).toList();
    }
    return [];
  }

  // haversine
  static double distanceMeters(double lat1, double lon1, double lat2, double lon2) {
    const R = 6371000; // meters
    final dLat = _deg2rad(lat2 - lat1);
    final dLon = _deg2rad(lon2 - lon1);
    final a = sin(dLat/2)*sin(dLat/2) + cos(_deg2rad(lat1)) * cos(_deg2rad(lat2)) * sin(dLon/2)*sin(dLon/2);
    final c = 2 * atan2(sqrt(a), sqrt(1-a));
    return R * c;
  }
  static double _deg2rad(double deg) => deg * pi / 180;

  static Future<void> checkLocationAndReport() async {
    // permission check must be done in UI earlier
    Position pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    final stations = await getStations();
    for (final s in stations) {
      final d = distanceMeters(pos.latitude, pos.longitude, s.lat, s.lon);
      if (d <= s.radiusMeters) {
        // we are inside the station area -> report enter
        await _reportEvent('enter', s.id, pos);
        return;
      }
    }
    // If not inside any station, optionally report that user left area
    await _reportEvent('exit', null, pos);
  }

  static Future<void> _reportEvent(String type, String? stationId, Position pos) async {
    final uri = Uri.parse('$API_BASE/journey/$type');
    // include auth token and device id
    final body = {
      'stationId': stationId,
      'lat': pos.latitude,
      'lon': pos.longitude,
      'timestamp': DateTime.now().toUtc().toIso8601String(),
    };
    // send token in headers (implement secure storage)
    await http.post(uri, headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer <token>',
    }, body: jsonEncode(body));
  }
}
