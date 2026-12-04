import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:booking_app/models/trip.dart';
import 'package:booking_app/widgets/trip_card.dart';

class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {
  List<Trip> trips = [];
  @override
  void initState() {
    super.initState();
    loadTrips().then((loaded) {
      setState(() {
        trips = loaded;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final date = args['date'] as DateTime;

    final filtered = trips
        .where(
          (trip) =>
              trip.originKey == args['origin'] &&
              trip.destinationKey == args['destination'],
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text('available_trips'.tr())),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Center(
              child: Text(
                '${'origin'.tr()}: ${(args['origin'] as String).tr()}\n'
                '${'destination'.tr()}: ${(args['destination'] as String).tr()}\n'
                '${'date'.tr()}: ${date.day}/${date.month}/${date.year}',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final trip = filtered[index];
                return TripCard(
                  trip: trip,
                  onBookPressed: () async {
                    final seats = await Navigator.pushNamed(
                      context,
                      '/seats',
                      arguments: trip,
                    );
                    if (seats != null) {
                      await Navigator.pushNamed(
                        context,
                        '/passengers',
                        arguments: {'trip': trip, 'seats': seats},
                      );
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
