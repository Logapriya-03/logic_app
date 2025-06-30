import 'package:flutter/material.dart';

class EmptyScreenText extends StatelessWidget {
  const EmptyScreenText({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('No tasks added yet'))
    );
  }
}
