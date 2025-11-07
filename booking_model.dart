class BookingModel {
  final String bookingId;
  final String userId;
  final String fromStation;
  final String toStation;
  final DateTime travelDate;
  final double fare;
  final bool isPaid;
  final String ticketQr;   // maybe a string URL or data for QR

  BookingModel({
    required this.bookingId,
    required this.userId,
    required this.fromStation,
    required this.toStation,
    required this.travelDate,
    required this.fare,
    required this.isPaid,
    required this.ticketQr,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      bookingId: json['bookingId'] as String,
      userId: json['userId'] as String,
      fromStation: json['fromStation'] as String,
      toStation: json['toStation'] as String,
      travelDate: DateTime.parse(json['travelDate'] as String),
      fare: (json['fare'] as num).toDouble(),
      isPaid: json['isPaid'] as bool,
      ticketQr: json['ticketQr'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookingId': bookingId,
      'userId': userId,
      'fromStation': fromStation,
      'toStation': toStation,
      'travelDate': travelDate.toIso8601String(),
      'fare': fare,
      'isPaid': isPaid,
      'ticketQr': ticketQr,
    };
  }
}
