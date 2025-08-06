import 'dart:async';
import 'dart:isolate';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class IsolateDemoScreen extends StatefulWidget {
  const IsolateDemoScreen({super.key});

  @override
  State<IsolateDemoScreen> createState() => _IsolateDemoScreenState();
}

class _IsolateDemoScreenState extends State<IsolateDemoScreen> {
  String status = "Press a button to start";

  ///  UI Thread version (blocks UI)
  void runWithoutIsolate() {
    setState(() {
      status = "Running on main thread...";
    });

    final stopwatch = Stopwatch()..start();

    // Heavy task
    int sum = 0;
    for (int i = 0; i < 1000000000; i++) {
      sum += i;
    }

    stopwatch.stop();
    setState(() {
      status = "Done (Main thread) in ${stopwatch.elapsed.inSeconds} sec";
    });
  }

  /// 🚀 With Isolate using `compute` (safest for simple tasks)
  Future<void> runWithIsolate() async {
    setState(() {
      status = "Running in isolate...";
    });

    final stopwatch = Stopwatch()..start();

    final int result = await compute(heavyTask, 1000000000);

    stopwatch.stop();
    setState(() {
      status = "Done (Isolate) in ${stopwatch.elapsed.inSeconds} sec";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Isolate Demo")),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(status, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: runWithoutIsolate,
              child: const Text("Run without isolate (UI freezes)"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: runWithIsolate,
              child: const Text("Run with isolate (UI smooth)"),
            ),
          ],
        ),
      ),
    );
  }
}

/// Runs in a separate isolate
int heavyTask(int count) {
  int sum = 0;
  for (int i = 0; i < count; i++) {
    sum += i;
  }
  return sum;
}
