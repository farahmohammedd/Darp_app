import 'package:flutter/material.dart';

class SeatWidget extends StatelessWidget {
  final int number;
  final bool isBooked;
  final bool isSelected;
  final VoidCallback onTap;

  const SeatWidget({
    super.key,
    required this.number,
    required this.isBooked,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color color;
    if (isBooked) {
      color = Colors.grey;
    } else if (isSelected) {
      color = Colors.blue;
    } else {
      color = Colors.white;
    }

    return GestureDetector(
      onTap: isBooked ? null : onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(child: Text('$number')),
      ),
    );
  }
}