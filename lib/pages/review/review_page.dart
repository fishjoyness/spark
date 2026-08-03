import 'package:flutter/material.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});
  @override
  Widget build(BuildContext c) => const _SimplePage(
    '\u590d\u76d8\u5206\u6790',
    Icons.auto_graph_rounded,
    '\u628a\u6570\u636e\u53d8\u6210\u4e0b\u4e00\u6b21\u66f4\u6e05\u695a\u7684\u884c\u52a8\u3002',
  );
}

class _SimplePage extends StatelessWidget {
  final String title, text;
  final IconData icon;
  const _SimplePage(this.title, this.icon, this.text);
  @override
  Widget build(BuildContext c) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 44, color: const Color(0xFF56AEE0)),
          const SizedBox(height: 14),
          Text(text, style: const TextStyle(color: Color(0xFF918B8E))),
        ],
      ),
    ),
  );
}
