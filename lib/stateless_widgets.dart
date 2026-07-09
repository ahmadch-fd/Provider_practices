import 'package:flutter/material.dart';

class StatelessWidgets extends StatelessWidget {
  StatelessWidgets({super.key});

  final ValueNotifier<int> _counter = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Stateless Widgets'))),
      body: ValueListenableBuilder(
        valueListenable: _counter,
        builder: (BuildContext context, value, child) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: Text("$value", style: TextStyle(fontSize: 35))),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                ElevatedButton(
                  onPressed: () {
                    _counter.value++;
                  },
                  child: Text('increment'),
                ),
                ElevatedButton(
                  onPressed: () {
                    _counter.value--;
                  },
                  child: Text('decrement'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
