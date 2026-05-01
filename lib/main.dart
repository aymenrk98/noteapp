import 'package:flutter/material.dart';
import 'package:noteapp/screen/homepage.dart';
import 'package:noteapp/screen/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF4F4F5)),

      home: Homepage(),
    );
  }
}
