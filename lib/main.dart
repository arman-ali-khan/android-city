import 'package:flutter/material.dart';
import 'package:myapp/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: const TextTheme(
          bodySmall: TextStyle(fontSize: 12.0, height: 1.2),
        ),
      ),
      home: const MainScreen(),
    );
  }
}
