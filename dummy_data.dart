class Ticket {
  final String id;
  final String passengerName;
  final String metroLine;
  final String status;

  Ticket({required this.id, required this.passengerName, required this.metroLine, required this.status});
}

List<Ticket> dummyTickets = [
  Ticket(id: 'T001', passengerName: 'Yash Ramdhun', metroLine: 'Red Line', status: 'Active'),
  Ticket(id: 'T002', passengerName: 'Ravina', metroLine: 'Blue Line', status: 'Used'),
];
