import 'dart:math';

class MessageService {
  final List<String> _messages = [
    "Hello, Flutter!",
    "Welcome to Modular!",
    "Dependency Injection Rocks!",
    "You're doing great!",
    "Keep learning!",
  ];

  String getRandomMessage() {
    final random = Random();
    return _messages[random.nextInt(_messages.length)];
  }
}
