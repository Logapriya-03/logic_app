import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int count = 0;

  void onButtonPressed() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter with reset'),),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Current count is $count'),
          SizedBox(height: 10.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: onButtonPressed,
                child: Text('Increase Count'),
              ),
              SizedBox(width: 5.0),
              Visibility(
                visible: count!=0,
                child: ElevatedButton(
                  onPressed: (){
                    setState(() {
                      count = 0;
                    });
                  },
                  child: Text('Reset Count'),
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}
