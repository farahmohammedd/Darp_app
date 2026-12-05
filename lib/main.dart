import 'package:booking_app/screens/booking_summary_screen.dart';
import 'package:booking_app/screens/passenger_screen.dart';
import 'package:booking_app/screens/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:booking_app/screens/trips_screen.dart';
import 'package:booking_app/screens/seat_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en', 'US'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      title: 'Darb',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 58, 77, 183),
        ),
      ),
      home: const SearchScreen(),
      routes: {
        '/trips': (context) => const TripsScreen(),
        '/seats': (context) => const SeatScreen(),
        '/passengers': (context) => const PassengerScreen(),
        '/summary': (context) => const BookingSummaryScreen(),
      },
    );
  }
}
