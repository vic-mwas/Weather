import 'package:flutter/material.dart';

class AdditionalInformation extends StatelessWidget {
  final IconData icondata;
  final String condition;
  final String data;
  double? aiwindSpeed;
  int? aiPressure;
  int? aiHumidity;
  AdditionalInformation({
    super.key,
    required this.icondata,
    required this.condition,
    required this.data,
    required this.aiwindSpeed,
    required this.aiPressure,
    required this.aiHumidity,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(21.0),
      child: SizedBox(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icondata,
              size: 32,
            ),
            Text(
              condition,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              data,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
