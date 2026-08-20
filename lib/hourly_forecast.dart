import 'package:flutter/material.dart';

class HourlyForecast extends StatelessWidget {
  final String time;
  final IconData iconData;
  final String temperature;
  const HourlyForecast({
    super.key,
    required this.time,
    required this.iconData,
    required this.temperature,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          child: Column(
            children: [
              Text(
                time,
                maxLines: 1,
                //overflow: TextOverflow.,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                iconData,
                size: 30,
              ),
              Text(
                temperature,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.normal,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
