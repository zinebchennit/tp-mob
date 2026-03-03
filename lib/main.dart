import 'package:flutter/material.dart';
import 'package:tp/screens/home_screen.dart';
import 'package:tp/screens/second_screen.dart';

void main() {
  runApp(
    const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        brightness: Brightness.light,
        shadowColor: Colors.deepPurple,
        splashColor: Colors.deepPurpleAccent,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        'second': (context) => const SecondScreen(),
        'first': (context) => const Home(title: 'TP1 Mobile '),
      },
      home:  Home(title: 'TP1 Mobile '),
    );
  }
}
