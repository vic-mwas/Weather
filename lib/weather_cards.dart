import 'package:flutter/material.dart';

class WeatherCards extends StatelessWidget {
  double currenttemp;
  String currentSky;
  String skyInfo;
  String cityName;

  WeatherCards({
    super.key,
    required this.currenttemp,
    required this.currentSky,
    required this.skyInfo,
    required this.cityName,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 208,
      width: double.infinity,
      child: Card(
        elevation: 20,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$currenttemp°C',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                cityName,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              Icon(
                currentSky == 'Clouds'
                    ? Icons.cloud
                    : currentSky == 'Rain'
                        ? Icons.cloudy_snowing
                        : currentSky == 'Thunderstorm'
                            ? Icons.flash_on
                            : Icons.wb_sunny_outlined,
                size: 65,
              ),
              Text(
                '        $currentSky\n $skyInfo ',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
