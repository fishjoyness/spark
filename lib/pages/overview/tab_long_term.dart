import 'package:flutter/material.dart';

class TabLongTerm extends StatelessWidget {
  const TabLongTerm({super.key});
  @override
  Widget build(BuildContext c) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text(
        '\u6708\u5e74\u89c4\u5212',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFECE8E8)),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '\u4e03\u6708\u4e3b\u9898',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 10),
            Text(
              '\u628a\u957f\u671f\u76ee\u6807\u62c6\u6210\u6bcf\u6708\u770b\u5f97\u89c1\u7684\u5c0f\u706b\u82b1\u3002',
              style: TextStyle(color: Color(0xFF918B8E)),
            ),
          ],
        ),
      ),
    ],
  );
}
