import 'package:dart_practice/providers/slider_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SliderWidget extends StatefulWidget {
  const SliderWidget({super.key});

  @override
  State<SliderWidget> createState() => _SliderState();
}

class _SliderState extends State<SliderWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Slider')),
      body: Consumer<SliderProvider>(
        builder: (BuildContext context, sliderProvider, child) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Slider(
              value: sliderProvider.value,
              onChanged: (newValue) {
                sliderProvider.setValue(newValue);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 50,
                  width: 50,
                  color: Colors.red.withValues(alpha: sliderProvider.value),
                ),
                const SizedBox(width: 20),
                Container(
                  height: 50,
                  width: 50,
                  color: Colors.green.withValues(alpha: sliderProvider.value),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
