import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController cityController = TextEditingController();
  String city = '';
  int temp = 0;
  String condition = '';
  List<Map<String, String>> forecast = [];

  void simulateWeather(String inputCity) {
    final random = Random();
    setState(() {
      city = inputCity;
      temp = 15 + random.nextInt(16); // 15°C to 30°C
      condition = ['Sunny', 'Cloudy', 'Rainy'][random.nextInt(3)];

      // 7-day forecast
      forecast = List.generate(7, (index) {
        return {
          'day': 'Day ${index + 1}',
          'temp': '${15 + random.nextInt(16)}°C',
          'condition': ['Sunny', 'Cloudy', 'Rainy'][random.nextInt(3)],
        };
      });
    });
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('7-Day Weather App'),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter city name',
              ),
              onSubmitted: (value) => simulateWeather(value),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (cityController.text.isNotEmpty) {
                  simulateWeather(cityController.text);
                }
              },
              child: Text("Fetch Weather"),
            ),
            SizedBox(height: 20),
            if (city.isNotEmpty)
              Column(
                children: [
                  Text(
                    '$city: $temp°C, $condition',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Text(
                    '7-Day Forecast',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Column(
                    children: forecast
                        .map(
                          (day) => Card(
                            elevation: 2,
                            margin: EdgeInsets.symmetric(vertical: 5),
                            child: ListTile(
                              leading: Icon(Icons.wb_sunny),
                              title: Text(day['day']!),
                              subtitle: Text(
                                '${day['temp']} - ${day['condition']}',
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
