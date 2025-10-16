import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "My App", home: Myhomepage());
  }
}

class Myhomepage extends StatefulWidget {
  const Myhomepage({super.key});

  @override
  State<Myhomepage> createState() => _MyhomepageState();
}

class _MyhomepageState extends State<Myhomepage> {
  @override
  Widget build(BuildContext context) {
    List<Widget> data = [];
    for (var i = 0; i < 20; i++) {
      var menu =  Text( "ລາຍການ $i",
          style: TextStyle(fontSize: 25, color: Colors.deepOrange),
        ),
      data.add(menu);
    }

    return Scaffold(
      appBar: AppBar(title: Text("Hello"), backgroundColor: Colors.green),
      body: Center(child: ListView(children: data)),
    );
  }
  
}
