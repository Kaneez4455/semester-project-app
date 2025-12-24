import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'home_page.dart'; // Your home page

void main() {
  // Initialize FFI for desktop (Windows/macOS/Linux)
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  runApp(BloodDonationApp());
}

class BloodDonationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blood Donation App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: HomePage(), // Your home page widget
    );
  }
}
