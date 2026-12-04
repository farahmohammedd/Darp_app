import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:booking_app/models/trip.dart';

class PassengerScreen extends StatefulWidget {
  const PassengerScreen({super.key});

  @override
  State<PassengerScreen> createState() => _PassengerScreenState();
}

class _PassengerScreenState extends State<PassengerScreen> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final trip = args['trip'] as Trip;
    final seats = args['seats'] as List<int>;
    return Scaffold(
      appBar: AppBar(title: Text('passenger_details'.tr())),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Column(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text(
                          '${'seat_selection'.tr()}: ${seats.join(', ')}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),

                        Text(
                          '${'trip_details'.tr()}: ${trip.originKey.tr()} to ${trip.destinationKey.tr()}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'name'.tr(),
                        border: const OutlineInputBorder(),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,

                      validator: (value) {
                        final nameRegExp = RegExp(
                          r'^[a-zA-Z\u0600-\u06FF\s]{3,}$',
                        );
                        if (value == null || value.isEmpty) {
                          return 'required_field'.tr();
                        }
                        if (!nameRegExp.hasMatch(value)) {
                          return 'error_invalid_name'.tr();
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 16.0),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'email'.tr(),
                        border: const OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      autovalidateMode: AutovalidateMode.onUserInteraction,

                      validator: (value) {
                        final emailRegExp = RegExp(
                          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                        );
                        if (value == null || value.isEmpty) {
                          return 'required_field'.tr();
                        }
                        if (!emailRegExp.hasMatch(value)) {
                          return 'error_invalid_email'.tr();
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16.0),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'phone'.tr(),
                        border: const OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        final phoneRegExp = RegExp(
                          r'^(010|011|012|015)[0-9]{8}$',
                        );
                        if (value == null || value.isEmpty) {
                          return 'required_field'.tr();
                        }
                        if (!phoneRegExp.hasMatch(value)) {
                          return 'error_invalid_phone'.tr();
                        }
                        return null;
                      },
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          // Proceed with booking
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('success'.tr())),
                          );
                        }
                      },
                      child: Text('book_now'.tr()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
