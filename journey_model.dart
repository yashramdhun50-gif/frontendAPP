class Journey {
  final String journeyId;
  final String userId;
  final String entryStationId;
  final DateTime entryTime;
  final String? exitStationId;
  final DateTime? exitTime;
  final int fareCoins;
  final bool charged;

  Journey({
    required this.journeyId,
    required this.userId,
    required this.entryStationId,
    required this.entryTime,
    this.exitStationId,
    this.exitTime,
    this.fareCoins = 0,
    this.charged = false,
  });

  factory Journey.fromJson(Map<String, dynamic> j) => Journey(
    journeyId: j['journeyId'],
    userId: j['userId'],
    entryStationId: j['entryStationId'],
    entryTime: DateTime.parse(j['entryTime']),
    exitStationId: j['exitStationId'],
    exitTime: j['exitTime'] != null ? DateTime.parse(j['exitTime']) : null,
    fareCoins: (j['fareCoins'] ?? 0) as int,
    charged: j['charged'] ?? false,
  );

  Map<String, dynamic> toJson() => {
    'journeyId': journeyId,
    'userId': userId,
    'entryStationId': entryStationId,
    'entryTime': entryTime.toIso8601String(),
    'exitStationId': exitStationId,
    'exitTime': exitTime?.toIso8601String(),
    'fareCoins': fareCoins,
    'charged': charged,
  };
}
