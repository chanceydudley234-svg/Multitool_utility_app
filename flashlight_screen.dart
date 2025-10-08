import 'package:flutter/material.dart';
import 'package:torch_light/torch_light.dart';

class FlashlightScreen extends StatelessWidget {
  Future<void> toggleFlashlight() async {
    try {
      bool isTorchAvailable = await TorchLight.isTorchAvailable();
      if (isTorchAvailable) {
        await TorchLight.enableTorch();
        await Future.delayed(Duration(seconds: 2));
        await TorchLight.disableTorch();
      }
    } catch (e) {
      print("Flashlight error: \$e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flashlight')),
      body: Center(
        child: ElevatedButton(
          child: Text('Toggle Flashlight'),
          onPressed: toggleFlashlight,
        ),
      ),
    );
  }
}