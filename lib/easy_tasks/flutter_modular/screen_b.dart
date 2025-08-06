import 'package:flutter/material.dart';

class ScreenB extends StatelessWidget {
  final String data;

  const ScreenB({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen B')),
      body: Center(
        child: Text(
          'Received Data: $data',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
