import 'package:flutter/material.dart';
import 'package:third_assignment/screen/dashboard.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:DashboardScreen(),
    );
  }
}