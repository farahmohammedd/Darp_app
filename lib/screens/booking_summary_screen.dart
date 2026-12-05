import 'package:flutter/material.dart';
import 'package:booking_app/models/trip.dart';
import 'package:easy_localization/easy_localization.dart';

class BookingSummaryScreen extends StatefulWidget {
  const BookingSummaryScreen({super.key});

  @override
  State<BookingSummaryScreen> createState() => _BookingSummaryScreenState();
}

class _BookingSummaryScreenState extends State<BookingSummaryScreen> {
  bool confirmed = false;
  @override
  Widget build(BuildContext context) {
    final summry = ModalRoute.of(context)!.settings.arguments as Map;
    final trip = summry['trip'] as Trip;
    final seats = summry['seats'] as List<int>;
    final name = summry['name'] as String;
    final email = summry['email'] as String;
    final phone = summry['phone'] as String;
    return Scaffold(
      appBar: AppBar(title: Text('booking_summary'.tr())),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                children: [
                  Text(
                    '${'trip_details'.tr()}: ${trip.originKey.tr()} → ${trip.destinationKey.tr()}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${'seats_selected'.tr()}: ${seats.join(', ')}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${'departure_time'.tr()}: ${trip.departureTime.hour.toString().padLeft(2, '0')}:${trip.departureTime.minute.toString().padLeft(2, '0')}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${'bus_class'.tr()}: ${trip.busClass.tr()}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                children: [
                  Text(
                    '${'passenger_details'.tr()}:',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${'name'.tr()}: $name',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${'email'.tr()}: $email',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${'phone'.tr()}: $phone',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Text(
                      '${'total_amount'.tr()}: ${trip.priceEgp * seats.length} ${'currency'.tr()}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (confirmed) {
                  return;
                }
                setState(() {
                  confirmed = true;
                });
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text('success'.tr())));
              },
              child: Text(confirmed ? 'success'.tr() : 'confirm_booking'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
