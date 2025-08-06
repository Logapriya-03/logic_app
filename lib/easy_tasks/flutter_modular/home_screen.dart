import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import 'message_services.dart';

class ModularHomeScreen extends StatelessWidget {
  const ModularHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final messageService = Modular.get<MessageService>(); // Inject here
    final randomMessage = messageService.getRandomMessage();

    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(randomMessage, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Modular.to.pushNamed('/screenA');
              },
              child: const Text('Go to Screen A'),
            ),
            ElevatedButton(
              onPressed: () {
                Modular.to.pushNamed('/screenB', arguments: randomMessage);
              },
              child: const Text('Go to Screen B (with message)'),
            ),
          ],
        ),
      ),
    );
  }
}
