import 'dart:convert';

import 'package:flutter/services.dart';

class Trip {
  final String tripId;
  final String originKey;
  final String destinationKey;
  final DateTime departureTime;
  final DateTime arrivalTime;
  final int durationMinutes;
  final String busClass;
  final int priceEgp;
  final int totalSeats;
  final List<int> availableSeats;

  Trip({
    required this.tripId,
    required this.originKey,
    required this.destinationKey,
    required this.departureTime,
    required this.arrivalTime,
    required this.durationMinutes,
    required this.busClass,
    required this.priceEgp,
    required this.totalSeats,
    required this.availableSeats,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      tripId: json['trip_id'],
      originKey: json['origin_key'],
      destinationKey: json['destination_key'],
      departureTime: DateTime.parse(
        (json['departure_time'] as String).substring(0, 19),
      ),
      arrivalTime: DateTime.parse(
        (json['arrival_time'] as String).substring(0, 19),
      ),
      durationMinutes: json['duration_minutes'],
      busClass: json['bus_class'],
      priceEgp: json['price_egp'],
      totalSeats: json['total_seats'],
      availableSeats: List<int>.from(json['available_seats']),
    );
  }

  bool get isSoldOut => availableSeats.isEmpty;
}

Future<List<Trip>> loadTrips() async {
  final text = await rootBundle.loadString('assets/data/trips.json');
  final list = jsonDecode(text) as List;
  return list.map((element) => Trip.fromJson(element)).toList();
}
