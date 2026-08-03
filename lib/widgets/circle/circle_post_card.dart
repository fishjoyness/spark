import 'package:flutter/material.dart';

class CirclePostCard extends StatelessWidget {
  final String content;
  const CirclePostCard({super.key, required this.content});
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(padding: const EdgeInsets.all(16), child: Text(content)),
  );
}
