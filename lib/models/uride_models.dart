class RouteStop {
  final String name;
  final String address;
  final String time;

  const RouteStop({
    required this.name,
    required this.address,
    required this.time,
  });
}

class ScheduleSlot {
  final String id;
  final String departureTime;
  final String arrivalTime;
  final int seatsLeft;

  const ScheduleSlot({
    required this.id,
    required this.departureTime,
    required this.arrivalTime,
    required this.seatsLeft,
  });
}

class ShuttleRoute {
  final String id;
  final String routeBadge;
  final String title;
  final String summaryPath;
  final double fare;
  final String estTravelTime;
  final String distance;
  final String plateNo;
  final String driverName;
  final List<RouteStop> stops;
  final List<ScheduleSlot> schedules;

  const ShuttleRoute({
    required this.id,
    required this.routeBadge,
    required this.title,
    required this.summaryPath,
    required this.fare,
    required this.estTravelTime,
    required this.distance,
    required this.plateNo,
    required this.driverName,
    required this.stops,
    required this.schedules,
  });
}

enum BookingStatus { upcoming, completed, cancelled }

class BookingRecord {
  final String refNo;
  final ShuttleRoute route;
  final String dateLabel;
  final String timeLabel;
  final String pickupLocation;
  final String destination;
  final int seatNo;
  final double fare;
  final String paymentMethod;
  BookingStatus status;
  String? cancellationReason;

  BookingRecord({
    required this.refNo,
    required this.route,
    required this.dateLabel,
    required this.timeLabel,
    required this.pickupLocation,
    required this.destination,
    required this.seatNo,
    required this.fare,
    required this.paymentMethod,
    this.status = BookingStatus.upcoming,
    this.cancellationReason,
  });
}