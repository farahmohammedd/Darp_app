import 'package:flutter/material.dart';
import 'package:booking_app/models/trip.dart';
import 'package:easy_localization/easy_localization.dart';

class TripCard extends StatelessWidget {
  final Trip trip;
  final VoidCallback onBookPressed;

  const TripCard({super.key, required this.trip, required this.onBookPressed});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_formatTime(trip.departureTime)} → ${_formatTime(trip.arrivalTime)}',
            ),
            Text(_formatDuration(trip.durationMinutes)),
            Text('${'bus_class'.tr()}: ${trip.busClass.tr()}'),
            Text('${'price'.tr()}: ${trip.priceEgp} ${'currency'.tr()}'),
            Text('${'remaining_seats'.tr()}: ${trip.availableSeats.length}'),
            ElevatedButton(
              onPressed: trip.isSoldOut
                  ? null
                  : () {
                      onBookPressed();
                    },
              child: Text(trip.isSoldOut ? 'sold_out'.tr() : 'book_now'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatTime(DateTime time) {
  final hour = time.hour.toString().padLeft(2, '0');
  final minute = time.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

String _formatDuration(int totalMinutes) {
  final hours = totalMinutes ~/ 60;
  final minutes = totalMinutes % 60;
  if (minutes == 0) {
    return '$hours ${'hours_short'.tr()}';
  }
  return '$hours ${'hours_short'.tr()} $minutes ${'minutes_short'.tr()}';
}
