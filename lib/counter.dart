import 'package:dart_practice/providers/counter_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Counter'))),
      body: Consumer<MyCounter>(
        builder: (context, value, child) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Text(
                value.counter.toString(),
                style: TextStyle(fontSize: 40),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 80,
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {
                      value.increment();
                    },
                    child: Text("increment"),
                  ),
                ),
                SizedBox(width: 20),
                SizedBox(
                  height: 80,
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {
                      value.decrement();
                    },
                    child: Text("decrement"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
