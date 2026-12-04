import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:booking_app/widgets/seat_widget.dart';
import 'package:booking_app/models/trip.dart';

class SeatScreen extends StatefulWidget {
  const SeatScreen({super.key});

  @override
  State<SeatScreen> createState() => _SeatScreenState();
}

class _SeatScreenState extends State<SeatScreen> {
  List<int> selectedSeats = [];

  @override
  Widget build(BuildContext context) {
    final trip = ModalRoute.of(context)!.settings.arguments as Trip;
    return Scaffold(
      appBar: AppBar(title: Text('seat_selection'.tr())),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: (trip.totalSeats / 4).ceil() * 5,
              itemBuilder: (context, i) {
                final col = i % 5;
                if (col == 2) return const SizedBox();
                final number = (i ~/ 5) * 4 + (col < 2 ? col + 1 : col);
                if (number > trip.totalSeats) return const SizedBox();

                return SeatWidget(
                  number: number,
                  isBooked: !trip.availableSeats.contains(number),
                  isSelected: selectedSeats.contains(number),
                  onTap: () {
                    if (selectedSeats.contains(number)) {
                      setState(() => selectedSeats.remove(number));
                    } else if (selectedSeats.length < 4) {
                      setState(() => selectedSeats.add(number));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('error_select_seat'.tr())),
                      );
                    }
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: selectedSeats.isEmpty
                  ? null
                  : () => Navigator.pop(context, selectedSeats),
              child: Text('next'.tr()),
            ),
          ),
        ],
      ),
    );
  }
}
