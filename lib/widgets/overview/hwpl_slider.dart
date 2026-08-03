import 'package:flutter/material.dart';

class HwplSlider extends StatelessWidget {
  final String label;
  final double value;
  const HwplSlider({super.key, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox(width: 80, child: Text(label)),
      Expanded(child: LinearProgressIndicator(value: value)),
    ],
  );
}
