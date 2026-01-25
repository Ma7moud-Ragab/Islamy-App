import 'package:flutter/material.dart';
import 'package:islami/views/segmentButton_screen.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('assets/images/background_radio.png', fit: BoxFit.fill),
        Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image(image: AssetImage('assets/images/islami.png')),
              ),
              SizedBox(height: 20),
              MySegmentedButtons()
            ],
          ),
        ),
      ],
    );
  }
}
