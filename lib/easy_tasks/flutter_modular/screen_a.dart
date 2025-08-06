import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

class ScreenA extends StatelessWidget {
  const ScreenA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen A')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Modular.to.pop(); // Go back to previous screen
          },
          child: const Text('Back to Home'),
        ),
      ),
    );
  }
}
