import 'package:flutter/material.dart';

void main() {
  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFF9E9E9E),
        appBar: AppBar(
          title: Text('My Hobbies'),
        ),
        body: Padding(
          padding: EdgeInsets.all(40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HobbyCard(
                title: 'Travelling',
                iconData: Icons.travel_explore,
                color: const Color(0xFF4CAF50),
              ),
              HobbyCard(
                title: 'Skating',
                iconData: Icons.skateboarding,
                color: const Color(0xFF607D8B),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HobbyCard extends StatelessWidget {
  final String title;
  final IconData iconData;
  final Color color;
  const HobbyCard({
    super.key,
    required this.title,
    required this.iconData,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(30, 40, 20, 40),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.only(right: 20),
              child: Icon(iconData, color: Colors.white),
            ),
            Text(title, style: TextStyle(color: Colors.white, fontSize: 30)),
          ],
        ),
      ),
    );
  }
}
