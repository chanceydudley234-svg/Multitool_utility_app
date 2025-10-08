import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';

class CompassScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Compass')),
      body: Center(
        child: StreamBuilder<double>(
          stream: FlutterCompass.events,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              double direction = snapshot.data!;
              return Transform.rotate(
                angle: (direction * (3.1415926535 / 180) * -1),
                child: Icon(Icons.navigation, size: 100),
              );
            } else {
              return Text("Loading compass...");
            }
          },
        ),
      ),
    );
  }
}