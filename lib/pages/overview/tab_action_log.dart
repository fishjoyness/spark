import 'package:flutter/material.dart';

class TabActionLog extends StatelessWidget {
  const TabActionLog({super.key});
  @override
  Widget build(BuildContext c) => ListView(
    padding: const EdgeInsets.all(20),
    children: const [
      Text(
        '\u884c\u4e3a\u65e5\u5fd7',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
      SizedBox(height: 12),
      _Log('08:30', '\u65e9\u9910\u4e0e\u4eca\u65e5\u8ba1\u5212'),
      _Log('09:00', '\u6df1\u5ea6\u5de5\u4f5c\uff1a\u524d\u7aef\u8bbe\u8ba1'),
      _Log('12:20', '\u5348\u9910\u4e0e\u4f11\u606f'),
      _Log('14:00', '\u9879\u76ee\u63a8\u8fdb'),
    ],
  );
}

class _Log extends StatelessWidget {
  final String time, text;
  const _Log(this.time, this.text);
  @override
  Widget build(BuildContext c) => Container(
    margin: const EdgeInsets.only(bottom: 9),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFECE8E8)),
    ),
    child: Row(
      children: [
        Text(time, style: const TextStyle(color: Color(0xFF918B8E))),
        const SizedBox(width: 22),
        Text(text),
      ],
    ),
  );
}
