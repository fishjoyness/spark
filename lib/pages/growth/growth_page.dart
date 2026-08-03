import 'package:flutter/material.dart';
import '../../core/growth_day.dart';
import '../../widgets/common/spark_ui.dart';
import 'hope_timeline_page.dart';
import 'report_archive_page.dart';
import 'timeline_detail_page.dart';

class GrowthPage extends StatefulWidget {
  const GrowthPage({super.key});
  @override
  State<GrowthPage> createState() => _GrowthPageState();
}

class _GrowthPageState extends State<GrowthPage> {
  int section = 0;
  int trendPeriod = 0;
  int reportPeriod = 0;
  late int selectedWeek = sparkWeekOfYear();
  final periods = const ['3 \u4e2a\u6708', '6 \u4e2a\u6708', '1 \u5e74'];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('\u6210\u957f'),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 14),
          child: Material(
            color: Theme.of(context).colorScheme.surface,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HopeTimelinePage()),
              ),
              child: const SizedBox(
                width: 38,
                height: 38,
                child: Icon(Icons.timeline_rounded, size: 19),
              ),
            ),
          ),
        ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 30),
      children: [
        SparkTopTabs(
          labels: const [
            '\u6210\u957f',
            '\u6d1e\u5bdf',
            '\u6210\u957f\u62a5\u544a',
            '\u4eba\u751f\u8f74',
          ],
          selectedIndex: section,
          onChanged: (value) => setState(() => section = value),
        ),
        const SizedBox(height: 12),
        if (section == 0) ..._growthContent(context),
        if (section == 1) ..._insightContent,
        if (section == 2) ..._reportContent(context),
        if (section == 3) ..._timelineContent(context),
      ],
    ),
  );

  List<Widget> _growthContent(BuildContext context) => [
    const _SparkHero(),
    const SizedBox(height: 12),
    const SparkSection(
      title: '\u8d44\u4ea7',
      child: SparkCard(
        child: Column(
          children: [
            Row(
              children: [
                MetricChip(value: '286', label: '\u4e13\u6ce8\u5929\u6570'),
                MetricChip(
                  value: '412h',
                  label: '\u5fc3\u6d41\u65f6\u957f',
                  color: sparkPurple,
                ),
              ],
            ),
            SizedBox(height: 8),
            Divider(),
            SizedBox(height: 8),
            Row(
              children: [
                MetricChip(
                  value: '638',
                  label: '\u6210\u957f\u8bb0\u5f55',
                  color: sparkGreen,
                ),
                MetricChip(
                  value: '94',
                  label: '\u5b8c\u6210\u76ee\u6807',
                  color: sparkOrange,
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    const SizedBox(height: 12),
    SparkSection(
      title: '\u8d8b\u52bf',
      trailing: PopupMenuButton<int>(
        initialValue: trendPeriod,
        onSelected: (value) => setState(() => trendPeriod = value),
        itemBuilder: (_) => List.generate(
          periods.length,
          (i) => PopupMenuItem(value: i, child: Text(periods[i])),
        ),
        child: Text(
          periods[trendPeriod],
          style: const TextStyle(fontSize: 12, color: sparkBlue),
        ),
      ),
      child: const SparkCard(
        child: Column(
          children: [
            _TrendRow(
              label: '\u4e13\u6ce8\u80fd\u529b',
              state: '\u6301\u7eed\u4e0a\u5347',
              color: sparkBlue,
              values: [3, 4, 4, 6, 5, 7, 8],
            ),
            Divider(height: 15),
            _TrendRow(
              label: '\u6267\u884c\u80fd\u529b',
              state: '\u4fdd\u6301\u7a33\u5b9a',
              color: sparkGreen,
              values: [5, 6, 5, 6, 6, 5, 6],
            ),
            Divider(height: 15),
            _TrendRow(
              label: '\u6062\u590d\u80fd\u529b',
              state: '\u6709\u6240\u4e0b\u964d',
              color: sparkOrange,
              values: [8, 7, 7, 6, 5, 6, 4],
            ),
            Divider(height: 15),
            _TrendRow(
              label: '\u60c5\u7eea\u7a33\u5b9a\u6027',
              state: '\u7a33\u6b65\u6539\u5584',
              color: sparkPurple,
              values: [4, 5, 4, 6, 6, 7, 7],
            ),
          ],
        ),
      ),
    ),
  ];

  List<Widget> get _insightContent => const [
    SparkSection(
      title: 'AI \u6d1e\u5bdf',
      child: Column(
        children: [
          _InsightCard(
            eyebrow: '\u7761\u7720 \u00d7 \u6df1\u5ea6\u4e13\u6ce8',
            title:
                '\u7761\u7720\u8d85\u8fc7 7 \u5c0f\u65f6\u65f6\uff0c\u7b2c\u4e8c\u5929\u6df1\u5ea6\u4e13\u6ce8\u5e73\u5747\u589e\u52a0 53 \u5206\u949f\u3002',
            evidence: '\u8fc7\u53bb 42 \u5929 \u00b7 31 \u7ec4\u8bb0\u5f55',
            color: sparkBlue,
          ),
          SizedBox(height: 8),
          _InsightCard(
            eyebrow: '\u65f6\u95f4 \u00d7 \u9879\u76ee\u8d28\u91cf',
            title:
                '\u9ad8\u8d28\u91cf\u9879\u76ee\u63a8\u8fdb\u5927\u591a\u53d1\u751f\u5728\u4e0b\u5348 2 \u70b9\u4ee5\u540e\u3002',
            evidence:
                '\u8fc7\u53bb 3 \u4e2a\u6708 \u00b7 26 \u6b21\u5fc3\u6d41',
            color: sparkPurple,
          ),
          SizedBox(height: 8),
          _InsightCard(
            eyebrow: '\u8fd0\u52a8 \u00d7 \u5b66\u4e60',
            title:
                '\u8fd0\u52a8\u5f53\u5929\u665a\u4e0a\uff0c\u9605\u8bfb\u548c\u5b66\u4e60\u66f4\u5bb9\u6613\u8fbe\u5230\u8ba1\u5212\u503c\u3002',
            evidence: '\u8fc7\u53bb 8 \u5468',
            color: sparkGreen,
          ),
        ],
      ),
    ),
  ];

  List<Widget> _reportContent(BuildContext context) => [
    Row(
      children: [
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () async {
              final result = await Navigator.push<int>(
                context,
                MaterialPageRoute(
                  builder: (_) => ReportArchivePage(selectedWeek: selectedWeek),
                ),
              );
              if (result != null) setState(() => selectedWeek = result);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '\u7b2c$selectedWeek\u5468',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 3),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: sparkMuted,
                  ),
                ],
              ),
            ),
          ),
        ),
        TextButton(onPressed: () {}, child: const Text('\u751f\u6210')),
      ],
    ),
    const SizedBox(height: 4),
    SparkTopTabs(
      labels: const ['\u5468\u5ea6', '\u6708\u5ea6', '\u5e74\u5ea6'],
      selectedIndex: reportPeriod,
      onChanged: (value) => setState(() => reportPeriod = value),
    ),
    const SizedBox(height: 10),
    SparkCard(
      child: Row(
        children: [
          MetricChip(
            value: reportPeriod == 0
                ? '82%'
                : reportPeriod == 1
                ? '78%'
                : '74%',
            label: '\u76ee\u6807\u5b8c\u6210',
            color: sparkGreen,
          ),
          MetricChip(
            value: reportPeriod == 0
                ? '11.4h'
                : reportPeriod == 1
                ? '42h'
                : '486h',
            label: '\u6df1\u5ea6\u5fc3\u6d41',
          ),
          MetricChip(
            value: reportPeriod == 0
                ? '6/7'
                : reportPeriod == 1
                ? '24'
                : '41',
            label: '\u6709\u6548\u6210\u957f',
            color: sparkPurple,
          ),
        ],
      ),
    ),
    const SizedBox(height: 10),
    const SparkSection(
      title: '\u80fd\u91cf\u70ed\u529b\u56fe',
      child: SparkCard(child: _CompactHeatMap()),
    ),
    const SizedBox(height: 10),
    const SparkSection(
      title: '\u672c\u671f\u603b\u7ed3',
      child: SparkCard(
        child: Text(
          '\u6267\u884c\u8282\u594f\u7a33\u5b9a\uff0c\u6062\u590d\u65f6\u95f4\u7565\u6709\u51cf\u5c11\u3002\u4e0b\u5468\u5148\u4fdd\u6301\u5f53\u524d\u76ee\u6807\uff0c\u7559\u51fa\u4e24\u4e2a\u7a7a\u767d\u665a\u4e0a\u3002',
          style: TextStyle(fontSize: 13.5, height: 1.35),
        ),
      ),
    ),
  ];

  List<Widget> _timelineContent(BuildContext context) => [
    SparkSection(
      title: '\u4eba\u751f\u8f74',
      trailing: IconButton(
        tooltip: '\u6dfb\u52a0\u4eba\u751f\u8282\u70b9',
        onPressed: () => _addTimelineNode(context),
        icon: const Icon(Icons.add_rounded, color: sparkBlue, size: 20),
      ),
      child: Column(
        children: [
          _TimelineRow(
            date: '2020.07',
            title: '\u5f00\u59cb\u8bb0\u5f55\u81ea\u5df1\u7684\u6210\u957f',
            color: sparkBlue,
            onTap: () => _openTimeline(context, 0),
          ),
          _TimelineRow(
            date: '2022.09',
            title: '\u53d1\u8868\u7b2c\u4e00\u7bc7\u8bba\u6587',
            color: sparkPurple,
            onTap: () => _openTimeline(context, 1),
          ),
          _TimelineRow(
            date: '2023.06',
            title:
                '\u7b2c\u4e00\u6b21\u72ec\u81ea\u53bb\u53e6\u4e00\u4e2a\u56fd\u5bb6',
            color: sparkOrange,
            onTap: () => _openTimeline(context, 2),
            last: true,
          ),
        ],
      ),
    ),
  ];

  void _openTimeline(BuildContext context, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TimelineDetailPage(index: index)),
    );
  }

  void _addTimelineNode(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(
          18,
          14,
          18,
          MediaQuery.viewInsetsOf(sheetContext).bottom + 18,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    '\u6dfb\u52a0\u4eba\u751f\u8282\u70b9',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(sheetContext),
                  child: const Text('\u4fdd\u5b58'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const TextField(
              autofocus: true,
              minLines: 3,
              maxLines: 5,
              decoration: InputDecoration(
                hintText:
                    '\u8fd9\u4e2a\u65f6\u523b\u53d1\u751f\u4e86\u4ec0\u4e48\uff1f',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => _showPhotoSource(sheetContext),
                    child: const Text('\u4ece\u76f8\u518c\u9009\u62e9'),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () => _showPhotoSource(sheetContext),
                    child: const Text('\u62cd\u6444\u7167\u7247'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showPhotoSource(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          '\u524d\u7aef\u9009\u62e9\u5165\u53e3\u5df2\u5b8c\u6210\uff0c\u771f\u5b9e\u76f8\u518c\u6743\u9650\u5c06\u5728\u6570\u636e\u63a5\u5165\u9636\u6bb5\u8fde\u63a5\u3002',
        ),
      ),
    );
  }
}

class _SparkHero extends StatelessWidget {
  const _SparkHero();
  @override
  Widget build(BuildContext context) => SparkCard(
    child: Column(
      children: [
        Row(
          children: [
            Container(
              width: 48,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFE6F1F6),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.local_fire_department_rounded,
                color: sparkBlue,
                size: 32,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\u5c0f\u706b\u82b1',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: sparkBlue,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    '\u5df2\u7ecf\u517b\u4e86 86 \u5929',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Row(
          children: [
            Expanded(
              child: LinearProgressIndicator(
                value: .60,
                minHeight: 5,
                color: sparkBlue,
                backgroundColor: Color(0xFFE8E9E7),
              ),
            ),
            SizedBox(width: 10),
            Text(
              '\u8ddd\u79bb\u201c\u7eff\u201d\u8fd8\u6709 4 \u4e2a\u6709\u6548\u6210\u957f\u5468',
              style: TextStyle(fontSize: 10, color: sparkMuted),
            ),
          ],
        ),
      ],
    ),
  );
}

class _TrendRow extends StatelessWidget {
  final String label;
  final String state;
  final Color color;
  final List<double> values;
  const _TrendRow({
    required this.label,
    required this.state,
    required this.color,
    required this.values,
  });
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: Row(
      children: [
        SizedBox(
          width: 92,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(state, style: TextStyle(fontSize: 10, color: color)),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(child: CustomPaint(painter: _MiniTrendPainter(values, color))),
      ],
    ),
  );
}

class _MiniTrendPainter extends CustomPainter {
  final List<double> values;
  final Color color;
  const _MiniTrendPainter(this.values, this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final maxValue = values.reduce((a, b) => a > b ? a : b);
    final minValue = values.reduce((a, b) => a < b ? a : b);
    final range = (maxValue - minValue).clamp(1, double.infinity);
    final path = Path();
    for (int i = 0; i < values.length; i++) {
      final x = i * size.width / (values.length - 1);
      final y =
          size.height -
          ((values[i] - minValue) / range * (size.height - 10)) -
          5;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _MiniTrendPainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.color != color;
}

class _InsightCard extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String evidence;
  final Color color;
  const _InsightCard({
    required this.eyebrow,
    required this.title,
    required this.evidence,
    required this.color,
  });
  @override
  Widget build(BuildContext context) => SparkCard(
    child: Column(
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
              eyebrow,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 9),
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            height: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 10),
        Text(evidence, style: const TextStyle(fontSize: 10, color: sparkMuted)),
      ],
    ),
  );
}

class _TimelineRow extends StatelessWidget {
  final String date;
  final String title;
  final Color color;
  final VoidCallback onTap;
  final bool last;

  const _TimelineRow({
    required this.date,
    required this.title,
    required this.color,
    required this.onTap,
    this.last = false,
  });

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 74,
            child: Text(
              date,
              style: const TextStyle(fontSize: 11, color: sparkMuted),
            ),
          ),
          SizedBox(
            width: 18,
            child: Column(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(top: 3),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: .75),
                    shape: BoxShape.circle,
                  ),
                ),
                if (!last)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: Theme.of(context).dividerColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: color.withValues(alpha: .18),
                    width: 1,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _CompactHeatMap extends StatelessWidget {
  const _CompactHeatMap();

  @override
  Widget build(BuildContext context) {
    const values = [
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
    return Align(
      alignment: Alignment.centerLeft,
      child: Wrap(
        spacing: 5,
        runSpacing: 5,
        children: [
          for (final value in values)
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: Color.lerp(
                  const Color(0xFFEAF1ED),
                  const Color(0xFF6FA58A),
                  value,
                ),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ],
      ),
    );
  }
}
