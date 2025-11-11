import 'package:flutter/material.dart';

enum Weather {
  cloudy(
    'PhnomPenh',
    'min 10.0°C',
    'max 30.0°C',
    '12.2°C',
    'assets/ex4/cloudy.png',
  ),
  sunny(
    'Rome', 
    'min 10.0°C', 
    'max 40.0°C', 
    '45.2°C', 
    'assets/ex4/sunny.png'
  ),
  sunnycloudy(
    'Paris',
    'min 10.0°C',
    'max 40.0°C',
    '22.2°C',
    'assets/ex4/sunnyCloudy.png',
  ),
  verycloudy(
    'Toulouse',
    'min 10.0°C',
    'max 40.0°C',
    '45.2°C',
    'assets/ex4/sunny.png',
  );

  final String city;
  final String min;
  final String max;
  final String current;
  final String image;
  const Weather(this.city, this.min, this.max, this.current, this.image);

  LinearGradient getGradient(String city) {
    switch (city.toLowerCase()) {
      case 'phnompenh':
        return LinearGradient(
          colors: [const Color(0xFFc47bf0), const Color(0xFFa37df6)],
        );

      case 'paris':
        return LinearGradient(
          colors: [const Color(0xFF70e8cd), const Color(0xFF65e5bf)],
        );

      case 'rome':
        return LinearGradient(
          colors: [const Color(0xFFea6594), const Color(0xFFe65d7e)],
        );

      case 'toulouse':
        return LinearGradient(
          colors: [const Color(0xFFf3b066), const Color(0xFFe8c19c)],
        );

      default:
        return LinearGradient(
          colors: [const Color(0xFF1d66f1), const Color(0xFF19d0fc)],
          begin: AlignmentGeometry.topLeft,
          end: AlignmentGeometry.bottomRight
        );
    }
  }
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF88c9f3),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.menu, color: Colors.white),
            ),
          ],
        ),
        backgroundColor: const Color(0xFFfef7ff),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WeatherCard(weather: Weather.cloudy),
                WeatherCard(weather: Weather.sunnycloudy),
                WeatherCard(weather: Weather.sunny),
                WeatherCard(weather: Weather.verycloudy),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class WeatherCard extends StatelessWidget {
  final Weather weather;
  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.symmetric(vertical: 12, horizontal: 5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: weather.getGradient(weather.city),
        ),

        child: Stack(
          children: [
            Positioned(
              right: -80,
              top: -20, 
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: weather.getGradient(weather.city)
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.asset(
                          weather.image,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            weather.city,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            weather.min,
                            style: TextStyle(color: const Color.fromARGB(190, 255, 255, 255)),
                          ),
                          Text(
                            weather.max,
                            style: TextStyle(color: const Color.fromARGB(190, 255, 255, 255)),
                          ),
                        ],
                      ),
                    ],
                  ),

                  Text(
                    weather.current,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
