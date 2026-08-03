import 'package:flutter/material.dart';

class CirclePage extends StatelessWidget {
  const CirclePage({super.key});
  @override
  Widget build(BuildContext c) => Scaffold(
    appBar: AppBar(
      title: const Text('\u4e2a\u4eba\u5708'),
      actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.add))],
    ),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFECE8E8)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(child: Text('J')),
                  SizedBox(width: 10),
                  Text('Joy', style: TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
              SizedBox(height: 15),
              Text(
                '\u4eca\u5929\u5b8c\u6210\u4e86\u6700\u91cd\u8981\u7684\u4e00\u4ef6\u4e8b\uff0c\u8bb0\u5f55\u4e0b\u8fd9\u4e2a\u5c0f\u706b\u82b1\u3002',
              ),
              SizedBox(height: 14),
              Text(
                '\u7ee7\u7eed\u4fdd\u6301 \u00b7 \u4e0e\u81ea\u5df1\u5171\u540c\u6210\u957f',
                style: TextStyle(fontSize: 12, color: Color(0xFF918B8E)),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
