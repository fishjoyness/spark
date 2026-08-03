import 'package:flutter/material.dart';
import '../../widgets/common/spark_ui.dart';
import 'growth_conversation_page.dart';

class GrowthReportPage extends StatefulWidget {
  const GrowthReportPage({super.key});
  @override
  State<GrowthReportPage> createState() => _GrowthReportPageState();
}

class _GrowthReportPageState extends State<GrowthReportPage> {
  int period = 0;
  final heat = const [
    .2,
    .4,
    .7,
    .3,
    .1,
    .5,
    .8,
    .9,
    .8,
    .6,
    .5,
    .3,
    .4,
    .7,
    .4,
    .6,
    .9,
    .7,
    .5,
    .2,
    .3,
    .8,
    .7,
    .5,
    .9,
    .6,
    .4,
    .8,
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('\u6210\u957f\u62a5\u544a'),
      actions: [
        TextButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const GrowthConversationPage()),
          ),
          icon: const Icon(Icons.push_pin_outlined, size: 17),
          label: const Text('AI \u5bf9\u8bdd'),
        ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                '\u7b2c 30 \u5468',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
              ),
            ),
            TextButton(onPressed: () {}, child: const Text('\u751f\u6210')),
          ],
        ),
        const SizedBox(height: 4),
        SparkTopTabs(
          labels: const ['\u5468\u5ea6', '\u6708\u5ea6', '\u5e74\u5ea6'],
          selectedIndex: period,
          onChanged: (value) => setState(() => period = value),
        ),
        const SizedBox(height: 10),
        SparkCard(
          child: Column(
            children: [
              Row(
                children: [
                  MetricChip(
                    value: period == 0
                        ? '82%'
                        : period == 1
                        ? '78%'
                        : '74%',
                    label: '\u6838\u5fc3\u76ee\u6807\u5b8c\u6210',
                    color: sparkGreen,
                  ),
                  MetricChip(
                    value: period == 0
                        ? '11.4h'
                        : period == 1
                        ? '42h'
                        : '486h',
                    label: '\u6df1\u5ea6\u5fc3\u6d41',
                    color: sparkBlue,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Divider(),
              const SizedBox(height: 10),
              Row(
                children: [
                  MetricChip(
                    value: period == 0
                        ? '6/7'
                        : period == 1
                        ? '24'
                        : '41',
                    label: '\u6709\u6548\u6210\u957f\u65e5/\u5468',
                    color: sparkPurple,
                  ),
                  const MetricChip(
                    value: '14:00',
                    label: '\u6700\u9ad8\u80fd\u65f6\u6bb5',
                    color: sparkOrange,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SparkSection(
          title: '\u80fd\u91cf\u70ed\u529b\u56fe',
          child: SparkCard(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 5,
                runSpacing: 5,
                children: [
                  for (final value in heat)
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Color.lerp(
                          const Color(0xFFE8EFEB),
                          const Color(0xFF6FA58A),
                          value,
                        ),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const SparkSection(
          title: '\u672c\u671f\u603b\u7ed3',
          child: SparkCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ReportParagraph(
                  label: '\u4e8b\u5b9e',
                  text:
                      '\u672c\u671f\u5b8c\u6210 6 \u5929\u6709\u6548\u6210\u957f\u8bb0\u5f55\uff0c\u6df1\u5ea6\u4e13\u6ce8 11.4 \u5c0f\u65f6\uff0c\u5b8c\u6210 8 \u9879\u6838\u5fc3\u76ee\u6807\u3002',
                  color: sparkBlue,
                ),
                Divider(height: 26),
                _ReportParagraph(
                  label: '\u539f\u56e0',
                  text:
                      '\u4e0a\u5348\u7684\u65f6\u95f4\u4fdd\u62a4\u8ba9\u6267\u884c\u66f4\u7a33\u5b9a\uff1b\u4e09\u6b21\u7761\u7720\u4e0d\u8db3\u4f7f\u6062\u590d\u80fd\u529b\u77ed\u6682\u4e0b\u964d\u3002',
                  color: sparkPurple,
                ),
                Divider(height: 26),
                _ReportParagraph(
                  label: '\u5efa\u8bae',
                  text:
                      '\u4e0b\u5468\u4fdd\u7559\u4e24\u4e2a\u65e0\u4efb\u52a1\u7684\u665a\u4e0a\uff0c\u4e0d\u589e\u52a0\u65b0\u76ee\u6807\uff0c\u5148\u6062\u590d\u7761\u7720\u8282\u594f\u3002',
                  color: sparkGreen,
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _ReportParagraph extends StatelessWidget {
  final String label;
  final String text;
  final Color color;
  const _ReportParagraph({
    required this.label,
    required this.text,
    required this.color,
  });
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.w500),
          ),
        ],
      ),
      const SizedBox(height: 7),
      Text(text, style: const TextStyle(height: 1.55)),
    ],
  );
}
