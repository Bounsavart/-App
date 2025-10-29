import 'package:flutter/material.dart';
import 'home.dart';
import 'about.dart';
import 'contact.dart';
import 'imageslider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigator Demo',
      initialRoute: '/',
      routes: {
        '/': (context) => Home(),
        '/about': (context) => About(),
        '/contact': (context) => Contact(),
        '/imageslider': (context) => Imageslider(),
      },
    );
  }
}
