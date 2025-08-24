import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  String city = "";
  String temp = "";
  String feelsLike = "";
  String windeSpeed = "";
  String humidity = "";
  String visibility = "";
  String heatindex = "";
  String pressure = "";
  String uvIndex = "";
  String description = "";
  String icon = "";
  String localTime = "";
  bool isLoading = false;

  TextEditingController cityController = TextEditingController();

  final String apiKey = "291e2d051e624ed488974910240410";
  final String baseURL = "http://api.weatherapi.com/v1/current.json";

  Future fetchWeather() async {
    setState(() {
      isLoading = true;
    });

    final url = "$baseURL?key=$apiKey&q=$city";
    final response = await http.get(
      Uri.parse(url),
      headers: {'accept': "application/json"},
    );
    final data = json.decode(response.body);

    setState(() {
      isLoading = false;
    });


    setState(() {
      //city = "Location: ${data['location']['name']}";
      temp = "Temparature: ${data['current']['temp_c']} °C";
      feelsLike = "Feels Like: ${data['current']['feelslike_c']} °C";
      windeSpeed = "Wind Speed: ${data['current']['windchill_c']} °C";
      humidity = "Humidity: ${data['current']['humidity']}";
      visibility = "Visibility: ${data['current']['vis_km']}";
      heatindex = " Heat Index: ${data['current']['heatindex_f']} °C";
      pressure = "Presuure: ${data['current']['pressure_in']} °C";
      uvIndex = "UV Index: ${data['current']['uv']}";
      description = data['current']['condition']['text'];
      icon = "https:${data['current']['feelslike_c']} °C";
      localTime = "Local Time: ${data['location']['localtime']}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: "Enter name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 11),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  city = cityController.text;
                });
                fetchWeather();
              },
              child: isLoading
                  ? SizedBox(
                      height: 21,
                      width: 21,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.amber,
                      ),
                    )
                  : Text('Get Weather'),
            ),
            SizedBox(height: 11),

            if(icon.isNotEmpty) Image.network(icon),

            SizedBox(height: 11),
            Text(
              temp,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 11),
            Text(
              humidity,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 11),
            Text(
              visibility,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 11),
            Text(
              feelsLike,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 11),
            Text(
              uvIndex,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 11),
            Text(
              localTime,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 11),
          ],
        ),
      ),
    );
  }
}
