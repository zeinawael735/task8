import 'package:flutter/material.dart';
import 'package:task8/CartScreen.dart';
import 'package:task8/CategoryScreen.dart';
import 'package:task8/GridViewScreen.dart';
import 'package:task8/homeScreen.dart';
import 'package:task8/loginScreen.dart';
import 'package:task8/notificationScreen.dart';
import 'package:task8/onBoarding.dart';
import 'package:task8/signUp.dart';
import 'package:task8/splashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
home: splashScreen(),

    );
  }
}
