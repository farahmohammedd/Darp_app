import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String? origin;
  String? destination;
  DateTime? date;
  final _formKey = GlobalKey<FormState>();

  final List<String> cities = [
    'cairo',
    'alexandria',
    'luxor',
    'aswan',
    'hurghada',
    'sharm_el_sheikh',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('app_title'.tr()),
        actions: [
          TextButton(
            onPressed: () {
              if (context.locale.languageCode == 'en') {
                context.setLocale(const Locale('ar'));
              } else {
                context.setLocale(const Locale('en'));
              }
            },
            child: Text('language_toggle'.tr()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownButtonFormField(
                      decoration: InputDecoration(
                        labelText: 'origin'.tr(),
                        border: const OutlineInputBorder(),
                      ),
                      items: cities
                          .map(
                            (city) => DropdownMenuItem(
                              value: city,
                              child: Text(city.tr()),
                            ),
                          )
                          .toList(),

                      onChanged: (value) {
                        setState(() {
                          origin = value;
                        });
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'required_field'.tr();
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField(
                      decoration: InputDecoration(
                        labelText: 'destination'.tr(),
                        border: const OutlineInputBorder(),
                      ),
                      items: cities
                          .map(
                            (city) => DropdownMenuItem(
                              value: city,
                              child: Text(city.tr()),
                            ),
                          )
                          .toList(),

                      onChanged: (value) {
                        setState(() {
                          destination = value;
                        });
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null) {
                          return 'required_field'.tr();
                        }

                        if (value == origin) {
                          return 'error_same_city'.tr();
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    FormField<DateTime>(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (date == null) {
                          return 'required_field'.tr();
                        }
                        return null;
                      },
                      builder: (field) => InkWell(
                        onTap: () {
                          showDatePicker(
                            context: context,
                            initialDate: date ?? DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 365),
                            ),
                            initialEntryMode: DatePickerEntryMode.calendarOnly,
                          ).then((selectedDate) {
                            if (selectedDate != null) {
                              setState(() {
                                date = selectedDate;
                                field.didChange(selectedDate);
                              });
                            }
                          });
                        },
                        child: InputDecorator(
                          isEmpty: date == null,
                          decoration: InputDecoration(
                            labelText: 'date'.tr(),
                            border: const OutlineInputBorder(),
                            suffixIcon: const Icon(Icons.calendar_today),
                            errorText: field.errorText,
                          ),
                          child: Text(
                            date == null
                                ? ''
                                : '${date!.day}/${date!.month}/${date!.year}',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.of(context).pushNamed(
                    '/trips',
                    arguments: {
                      'origin': origin,
                      'destination': destination,
                      'date': date,
                    },
                  );
                }
              },
              child: Text('search_trip'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
