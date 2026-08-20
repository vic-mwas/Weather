import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/additional_information.dart';
import 'package:weather_app/assets_manager.dart';
import 'package:weather_app/hourly_forecast.dart';
import 'package:weather_app/secrets.dart';
import 'package:weather_app/weather_cards.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late Future<Map<String, dynamic>> weather;
  final String cityName = 'Thika';
  double currentTemp = 0;
  double? aiwindSpeed;
  String currentSky = '';
  String skyInfo = '';
  int? aiPressure;
  int? aiHumidity;

  @override
  void initState() {
    super.initState();
    weather = getCurrentWeather();
  }

  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
      final res = await http.get(
        Uri.parse(
            'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=$ApiKey'),
      );

      final data = jsonDecode(res.body);

      if (data['cod'] != '200') {
        throw ('Oops!!An unexpected error occurred');
      }
      return data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          'Weather App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                weather = getCurrentWeather();
              });
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: getCurrentWeather(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );
          }
          final data = snapshot.data!;
          final mapData = data['list'][0];
          double currentTemp = data['list'][0]['main']['temp'];
          currentTemp = currentTemp - 273.15;
          currentTemp = double.parse(currentTemp.toStringAsFixed(1));
          aiwindSpeed = mapData['wind']['speed'];
          currentSky = mapData['weather'][0]['main'];
          skyInfo = mapData['weather'][0]['description'];
          aiPressure = mapData['main']['pressure'];
          aiHumidity = mapData['main']['humidity'];

          return Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  backgroundImage,
                  fit: BoxFit.fill,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WeatherCards(
                      cityName: cityName,
                      currenttemp: currentTemp,
                      currentSky: currentSky,
                      skyInfo: skyInfo,
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Weather Forecast',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    SizedBox(
                      height: 130,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 8,
                        itemBuilder: (context, index) {
                          final hourlyMainForecast =
                              data['list'][index + 1]; //main decl
                          final hourlySky =

                              ///main decl
                              hourlyMainForecast['weather'][0]['main'];
                          //temp & time dec using main dec to shorten
                          final hourlyTemp =
                              hourlyMainForecast['main']['temp'] - 273.15;
                          String finalTemp = "${hourlyTemp.toStringAsFixed(1)}";
                          final time =
                              DateTime.parse(hourlyMainForecast['dt_txt']);
                          return HourlyForecast(
                            time: DateFormat('j').format(time),
                            iconData: hourlySky == 'Clouds'
                                ? Icons.cloud
                                : hourlySky == 'Rain'
                                    ? Icons.cloudy_snowing
                                    : Icons.wb_sunny_outlined,
                            temperature: ('$finalTemp°C'),
                          );
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    const Text(
                      'Additional Information',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      children: [
                        AdditionalInformation(
                            aiPressure: null,
                            aiHumidity: aiHumidity,
                            aiwindSpeed: null,
                            icondata: Icons.water_drop,
                            condition: 'Humidity',
                            data: '$aiHumidity'),
                        AdditionalInformation(
                            aiwindSpeed: aiwindSpeed,
                            aiPressure: null,
                            aiHumidity: null,
                            icondata: Icons.wind_power,
                            condition: 'Wind Speed',
                            data: '$aiwindSpeed m/s'),
                        AdditionalInformation(
                            aiwindSpeed: null,
                            aiHumidity: null,
                            aiPressure: aiPressure,
                            icondata: Icons.speed_rounded,
                            condition: 'Pressure',
                            data: '$aiPressure'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
