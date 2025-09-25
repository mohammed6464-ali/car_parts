// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_application_car_parts/bottom_page.dart';
import 'package:flutter_application_car_parts/sign_up_page.dart';
import 'package:flutter_application_car_parts/welcome_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WelcomePage()
    );
  }
}
