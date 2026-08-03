import 'package:flutter/material.dart';

class TabAssessment extends StatelessWidget {
  const TabAssessment({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: const [
      _Title('\u72b6\u6001\u8bc4\u4f30'),
      SizedBox(height: 10),
      _Panel(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'HPWL \u72b6\u6001\u4eea\u8868\u76d8',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  '\u66f4\u65b0\u4e8e 10:20',
                  style: TextStyle(fontSize: 11, color: Color(0xFF918B8E)),
                ),
              ],
            ),
            SizedBox(height: 18),
            _Meter('\u4f53\u80fd\u00b7\u7cbe\u529b', .72),
            _Meter('\u5de5\u4f5c\u00b7\u4e13\u6ce8', .58),
            _Meter('\u6210\u957f\u00b7\u5b66\u4e60', .42),
            _Meter('\u8fde\u63a5\u00b7\u5173\u7cfb', .64),
          ],
        ),
      ),
      SizedBox(height: 22),
      _Title('\u7cfb\u7edf\u590d\u76d8\u4e0e\u6539\u8fdb'),
      SizedBox(height: 10),
      _Panel(
        child: Column(
          children: [
            _Insight(
              Color(0xFF63B989),
              'Keep \u4fdd\u6301',
              '\u628a\u4e0a\u5348\u7684\u6df1\u5ea6\u4e13\u6ce8\u7559\u7ed9\u6700\u91cd\u8981\u7684\u4e8b',
            ),
            _Insight(
              Color(0xFF898BD3),
              'Improve \u6539\u8fdb',
              '\u4e0b\u5348\u5bb9\u6613\u88ab\u6d88\u606f\u6253\u65ad\uff0c\u8bd5\u8bd5\u8bbe\u5b9a\u56de\u590d\u65f6\u6bb5',
            ),
            _Insight(
              Color(0xFFE29A98),
              'Stop \u505c\u6b62',
              '\u907f\u514d\u5728\u75b2\u60eb\u65f6\u5f00\u542f\u5927\u91cf\u5224\u65ad\u7684\u65b0\u4efb\u52a1',
            ),
          ],
        ),
      ),
      SizedBox(height: 22),
      _Title('\u4ef7\u503c\u4e3b\u5f20\u77e9\u9635'),
      SizedBox(height: 10),
      _Panel(
        child: SizedBox(
          height: 125,
          child: Center(
            child: Text(
              '\u91cd\u8981\u4e14\u7d27\u6025\u7684\u4e8b\uff0c\u5148\u505a\u4e00\u70b9\u70b9\u3002',
              style: TextStyle(color: Color(0xFF918B8E)),
            ),
          ),
        ),
      ),
    ],
  );
}

class _Title extends StatelessWidget {
  final String text;
  const _Title(this.text);
  @override
  Widget build(BuildContext c) =>
      Text(text, style: const TextStyle(fontWeight: FontWeight.w700));
}

class _Panel extends StatelessWidget {
  final Widget child;
  const _Panel({required this.child});
  @override
  Widget build(BuildContext c) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFECE8E8)),
    ),
    child: child,
  );
}

class _Meter extends StatelessWidget {
  final String text;
  final double value;
  const _Meter(this.text, this.value);
  @override
  Widget build(BuildContext c) => Padding(
    padding: const EdgeInsets.only(bottom: 13),
    child: Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(text, style: const TextStyle(fontSize: 12)),
        ),
        Expanded(
          child: LinearProgressIndicator(
            value: value,
            minHeight: 6,
            borderRadius: BorderRadius.circular(5),
            color: const Color(0xFF56AEE0),
            backgroundColor: const Color(0xFFF0EEEE),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${(value * 10).round()}/10',
          style: const TextStyle(fontSize: 11, color: Color(0xFF918B8E)),
        ),
      ],
    ),
  );
}

class _Insight extends StatelessWidget {
  final Color color;
  final String title, text;
  const _Insight(this.color, this.title, this.text);
  @override
  Widget build(BuildContext c) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('\u25cf', style: TextStyle(color: color)),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                text,
                style: const TextStyle(fontSize: 11, color: Color(0xFF918B8E)),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
