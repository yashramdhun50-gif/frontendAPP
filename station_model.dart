class Station {
  final String id;
  final String name;
  final double lat;
  final double lon;
  final double radiusMeters;

  Station({required this.id, required this.name, required this.lat, required this.lon, this.radiusMeters = 80});

  factory Station.fromJson(Map<String, dynamic> j) => Station(
    id: j['id'],
    name: j['name'],
    lat: (j['lat'] as num).toDouble(),
    lon: (j['lon'] as num).toDouble(),
    radiusMeters: (j['radiusMeters'] as num?)?.toDouble() ?? 80.0,
  );
}
