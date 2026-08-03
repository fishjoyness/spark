import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';

enum _AssetRange { week, month, year, all }

class _ReverseEntry {
  final String title;
  final String date;
  final String saving;

  const _ReverseEntry({
    required this.title,
    required this.date,
    required this.saving,
  });
}

class AssetsPage extends StatefulWidget {
  const AssetsPage({super.key});

  @override
  State<AssetsPage> createState() => _AssetsPageState();
}

class _AssetsPageState extends State<AssetsPage> {
  int _section = 0;
  _AssetRange _range = _AssetRange.month;
  final List<_ReverseEntry> _reverseEntries = [
    const _ReverseEntry(title: '取消没有继续使用的视频会员', date: '7月26日', saving: '¥25'),
    const _ReverseEntry(title: '没有冲动购买新键盘', date: '7月18日', saving: '¥399'),
    const _ReverseEntry(title: '睡前主动放下短视频', date: '7月12日', saving: '40分钟'),
  ];

  static const _rangeLabels = {
    _AssetRange.week: '近一周',
    _AssetRange.month: '近一月',
    _AssetRange.year: '近一年',
    _AssetRange.all: '全部',
  };

  static const _growthPoints = {
    _AssetRange.week: [34.0, 38.0, 40.0, 47.0, 50.0, 58.0, 63.0],
    _AssetRange.month: [
      18.0,
      23.0,
      28.0,
      27.0,
      36.0,
      41.0,
      48.0,
      55.0,
      60.0,
      68.0,
    ],
    _AssetRange.year: [
      12.0,
      17.0,
      23.0,
      31.0,
      38.0,
      44.0,
      51.0,
      57.0,
      64.0,
      72.0,
      79.0,
      88.0,
    ],
    _AssetRange.all: [
      5.0,
      9.0,
      15.0,
      23.0,
      34.0,
      48.0,
      61.0,
      70.0,
      78.0,
      86.0,
      93.0,
      100.0,
    ],
  };

  void _showAssetDetail({
    required String title,
    required String description,
    required String metric,
    required String stage,
    required int stars,
    required Color color,
    required List<String> records,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          '$stage · 未来影响 ${'★' * stars}${'☆' * (5 - stars)}',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    metric,
                    style: TextStyle(
                      color: color,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(description),
              const SizedBox(height: 20),
              Text('最近沉淀', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              for (final record in records)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(top: 8),
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(record)),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('资产来自 Today 中真实发生的任务、专注、阅读和行为日志，不需要重复记录。'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openReverseAccounting() async {
    var draft = '';
    var saving = '';
    var savingType = 0;
    final result = await showModalBottomSheet<_ReverseEntry>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20,
            0,
            20,
            MediaQuery.viewInsetsOf(context).bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('记录取舍', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              TextField(
                autofocus: true,
                minLines: 1,
                maxLines: 3,
                onChanged: (value) => draft = value,
                decoration: const InputDecoration(
                  hintText: '这次放弃了什么？',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  SizedBox(
                    width: 148,
                    child: SparkTopTabs(
                      labels: const ['金额', '时间'],
                      selectedIndex: savingType,
                      onChanged: (value) =>
                          setSheetState(() => savingType = value),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      onChanged: (value) => saving = value,
                      decoration: InputDecoration(
                        hintText: savingType == 0 ? '0 元' : '0 分钟',
                        filled: true,
                        fillColor: Colors.white,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    final value = draft.trim();
                    final saved = saving.trim();
                    if (value.isEmpty || saved.isEmpty) return;
                    Navigator.pop(
                      context,
                      _ReverseEntry(
                        title: value,
                        date: '今天',
                        saving: savingType == 0 ? '¥$saved' : '$saved分钟',
                      ),
                    );
                  },
                  child: const Text('保存'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (result == null || !mounted) return;
    setState(() => _reverseEntries.insert(0, result));
  }

  void _openAssetLedger() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const _AssetLedgerPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const tabs = ['资产', '曲线', '里程碑', '反向记账'];
    return Scaffold(
      appBar: AppBar(
        title: const Text('资产'),
        actions: [
          if (_section == 3)
            IconButton(
              tooltip: '添加反向记账',
              onPressed: _openReverseAccounting,
              icon: const Icon(Icons.add_rounded),
            ),
          if (_section == 3) const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        key: const PageStorageKey('assets-page'),
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
        children: [
          SparkTopTabs(
            labels: tabs,
            selectedIndex: _section,
            onChanged: (value) => setState(() => _section = value),
          ),
          const SizedBox(height: 12),
          if (_section == 0) ...[
            _AssetOverviewCard(
              reverseCount: _reverseEntries.length,
              onTap: _openAssetLedger,
            ),
            const SizedBox(height: 12),
            const SparkSection(title: '时间', child: _TimeAssetsCard()),
            const SizedBox(height: 12),
            SparkSection(
              title: '成长',
              child: Column(
                children: [
                  _GrowthAssetTile(
                    title: '知识',
                    metric: '126h',
                    detail: '学习和阅读',
                    color: sparkBlue,
                    onTap: () => _showAssetDetail(
                      title: '知识',
                      description: '学习和阅读',
                      metric: '126h',
                      stage: '沉淀',
                      stars: 4,
                      color: sparkBlue,
                      records: const [
                        '完成《深度学习》第二部分',
                        '本月完成 12 次论文阅读',
                        '整理 12 条工程学习笔记',
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  _GrowthAssetTile(
                    title: '技能',
                    metric: '4 项',
                    detail: '计算机',
                    color: sparkPurple,
                    onTap: () => _showAssetDetail(
                      title: '技能',
                      description: '计算机',
                      metric: '4 项',
                      stage: '积累',
                      stars: 5,
                      color: sparkPurple,
                      records: const [
                        '完成 Spark 前端第一轮',
                        '持续进行 Flutter 项目实践',
                        '完成一次接口异常排查',
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  _GrowthAssetTile(
                    title: '健康',
                    metric: '31h',
                    detail: '运动',
                    color: sparkGreen,
                    onTap: () => _showAssetDetail(
                      title: '健康',
                      description: '运动',
                      metric: '31h',
                      stage: '沉淀',
                      stars: 4,
                      color: sparkGreen,
                      records: const [
                        '本月完成 11 次训练',
                        '累计运动 31 小时',
                        '完成第一次 10 公里跑',
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  _GrowthAssetTile(
                    title: '作品',
                    metric: '12 件',
                    detail: '',
                    color: sparkOrange,
                    onTap: () => _showAssetDetail(
                      title: '作品',
                      description: '',
                      metric: '12 件',
                      stage: '复利',
                      stars: 5,
                      color: sparkOrange,
                      records: const [
                        '完成 Spark 产品设计书第二版',
                        '发布 2 篇技术总结',
                        '整理个人项目作品档案',
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ] else if (_section == 1) ...[
            SparkSection(
              title: '增长曲线',
              child: _GrowthTimelineCard(
                range: _range,
                labels: _rangeLabels,
                points: _growthPoints[_range]!,
                onChanged: (value) => setState(() => _range = value),
              ),
            ),
          ] else if (_section == 2) ...[
            const SparkSection(title: '里程碑', child: _MilestoneTimeline()),
          ] else ...[
            SparkSection(
              title: '反向记账',
              trailing: IconButton(
                tooltip: '记录一次取舍',
                onPressed: _openReverseAccounting,
                icon: const Icon(Icons.add_rounded, size: 20),
              ),
              child: _ReverseAccountingCard(entries: _reverseEntries),
            ),
          ],
        ],
      ),
    );
  }
}

class _AssetOverviewCard extends StatelessWidget {
  final int reverseCount;
  final VoidCallback onTap;

  const _AssetOverviewCard({required this.reverseCount, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 13, 14, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '你的人生资产',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: sparkMuted),
                ],
              ),
              const SizedBox(height: 8),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '1,286',
                    style: TextStyle(fontSize: 29, fontWeight: FontWeight.w600),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 6, bottom: 5),
                    child: Text(
                      'GA',
                      style: TextStyle(
                        color: sparkMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.only(bottom: 5),
                    child: Text(
                      '本月 +84',
                      style: TextStyle(
                        color: sparkGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Divider(color: Theme.of(context).dividerColor),
              const SizedBox(height: 8),
              Row(
                children: [
                  const MetricChip(value: '318h', label: '主动投入'),
                  const MetricChip(
                    value: '4 类',
                    label: '成长资产',
                    color: sparkPurple,
                  ),
                  MetricChip(
                    value: '$reverseCount 次',
                    label: '主动取舍',
                    color: sparkOrange,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AssetLedgerPage extends StatefulWidget {
  const _AssetLedgerPage();

  @override
  State<_AssetLedgerPage> createState() => _AssetLedgerPageState();
}

class _AssetLedgerPageState extends State<_AssetLedgerPage> {
  int period = 0;

  static const records = [
    ('今天 16:20', 'Flutter 项目实践', '+8', sparkPurple),
    ('今天 10:42', '深度阅读 52 分钟', '+5', sparkBlue),
    ('7月27日 19:18', '完成 10 公里训练', '+7', sparkGreen),
    ('7月26日 14:06', '整理工程学习笔记', '+4', sparkOrange),
    ('7月24日 21:35', '长期项目阶段交付', '+12', sparkPurple),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('人生资产')),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '1,286',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                  ),
                  Text('本月 +84', style: TextStyle(color: sparkGreen)),
                ],
              ),
            ),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('每日')),
                ButtonSegment(value: 1, label: Text('每月')),
              ],
              selected: {period},
              showSelectedIcon: false,
              onSelectionChanged: (value) =>
                  setState(() => period = value.first),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SparkCard(
          child: Column(
            children: [
              for (var i = 0; i < records.length; i++) ...[
                ListTile(
                  dense: true,
                  visualDensity: const VisualDensity(vertical: -2),
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    period == 0
                        ? records[i].$2
                        : switch (i) {
                            0 => '7月累计',
                            1 => '6月累计',
                            2 => '5月累计',
                            3 => '4月累计',
                            _ => '3月累计',
                          },
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    period == 0 ? records[i].$1 : '${32 - i * 3} 次真实投入',
                  ),
                  trailing: Text(
                    period == 0 ? records[i].$3 : '+${84 - i * 11}',
                    style: TextStyle(
                      color: records[i].$4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (i != records.length - 1) const Divider(height: 1),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

class _TimeAssetsCard extends StatelessWidget {
  const _TimeAssetsCard();

  @override
  Widget build(BuildContext context) {
    const items = [
      ('考研', 78.0, sparkBlue),
      ('阅读', 52.0, sparkPurple),
      ('运动', 31.0, sparkGreen),
      ('娱乐', 28.0, sparkOrange),
      ('项目', 86.0, Color(0xFF62A9B7)),
    ];
    final maxValue = items.map((item) => item.$2).reduce(math.max);

    return SparkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('275 小时', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 13),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 11),
              child: _TimeBar(
                label: item.$1,
                hours: item.$2,
                fraction: item.$2 / maxValue,
                color: item.$3,
              ),
            ),
        ],
      ),
    );
  }
}

class _TimeBar extends StatelessWidget {
  final String label;
  final double hours;
  final double fraction;
  final Color color;

  const _TimeBar({
    required this.label,
    required this.hours,
    required this.fraction,
    required this.color,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox(
        width: 66,
        child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
      ),
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: LinearProgressIndicator(
            value: fraction,
            minHeight: 8,
            color: color,
            backgroundColor: color.withValues(alpha: .12),
          ),
        ),
      ),
      SizedBox(
        width: 48,
        child: Text(
          '${hours.toInt()}h',
          textAlign: TextAlign.right,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    ],
  );
}

class _GrowthAssetTile extends StatelessWidget {
  final String title;
  final String metric;
  final String detail;
  final Color color;
  final VoidCallback onTap;

  const _GrowthAssetTile({
    required this.title,
    required this.metric,
    required this.detail,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surface,
    borderRadius: BorderRadius.circular(14),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(
              context,
            ).colorScheme.outlineVariant.withValues(alpha: .58),
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  if (detail.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      detail,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
                ],
              ),
            ),
            Text(
              metric,
              style: TextStyle(color: color, fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 3),
            const Icon(
              Icons.chevron_right_rounded,
              color: sparkMuted,
              size: 19,
            ),
          ],
        ),
      ),
    ),
  );
}

class _GrowthTimelineCard extends StatelessWidget {
  final _AssetRange range;
  final Map<_AssetRange, String> labels;
  final List<double> points;
  final ValueChanged<_AssetRange> onChanged;

  const _GrowthTimelineCard({
    required this.range,
    required this.labels,
    required this.points,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final periodDelta = switch (range) {
      _AssetRange.week => '+29',
      _AssetRange.month => '+84',
      _AssetRange.year => '+612',
      _AssetRange.all => '+1,286',
    };
    return SparkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final value in _AssetRange.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 7),
                    child: ChoiceChip(
                      label: Text(labels[value]!),
                      selected: range == value,
                      onSelected: (_) => onChanged(value),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '1,286 GA',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    '当前成长资产',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
              const Spacer(),
              Text(
                '$periodDelta  ${labels[range]}',
                style: const TextStyle(
                  color: sparkGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 176,
            width: double.infinity,
            child: CustomPaint(
              painter: _AssetGrowthPainter(
                points: points,
                lineColor: sparkBlue,
                gridColor: Theme.of(context).dividerColor,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('开始', style: Theme.of(context).textTheme.labelMedium),
              Text(
                labels[range]!,
                style: Theme.of(context).textTheme.labelMedium,
              ),
              Text('现在', style: Theme.of(context).textTheme.labelMedium),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            '整体保持稳定上升。项目开发带来阶段性增长，阅读与运动则在持续形成缓慢复利。',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _AssetGrowthPainter extends CustomPainter {
  final List<double> points;
  final Color lineColor;
  final Color gridColor;

  const _AssetGrowthPainter({
    required this.points,
    required this.lineColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const padding = 10.0;
    final usableHeight = size.height - padding * 2;
    final maxPoint = points.reduce(math.max);
    final minPoint = points.reduce(math.min);
    final span = math.max(1.0, maxPoint - minPoint);

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: .7)
      ..strokeWidth = 1;
    for (var i = 1; i <= 3; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final offsets = <Offset>[];
    for (var i = 0; i < points.length; i++) {
      final x = points.length == 1
          ? size.width / 2
          : size.width * i / (points.length - 1);
      final normalized = (points[i] - minPoint) / span;
      final y = size.height - padding - normalized * usableHeight;
      offsets.add(Offset(x, y));
    }

    final linePath = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (var i = 1; i < offsets.length; i++) {
      final previous = offsets[i - 1];
      final current = offsets[i];
      final controlX = (previous.dx + current.dx) / 2;
      linePath.cubicTo(
        controlX,
        previous.dy,
        controlX,
        current.dy,
        current.dx,
        current.dy,
      );
    }

    final fillPath = Path.from(linePath)
      ..lineTo(offsets.last.dx, size.height)
      ..lineTo(offsets.first.dx, size.height)
      ..close();
    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            lineColor.withValues(alpha: .2),
            lineColor.withValues(alpha: .015),
          ],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      linePath,
      Paint()
        ..color = lineColor
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    for (final point in [offsets.first, offsets.last]) {
      canvas.drawCircle(point, 4.5, Paint()..color = lineColor);
      canvas.drawCircle(
        point,
        2,
        Paint()..color = Colors.white.withValues(alpha: .95),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AssetGrowthPainter oldDelegate) =>
      oldDelegate.points != points ||
      oldDelegate.lineColor != lineColor ||
      oldDelegate.gridColor != gridColor;
}

class _MilestoneTimeline extends StatelessWidget {
  const _MilestoneTimeline();

  @override
  Widget build(BuildContext context) {
    const milestones = [
      ('7月', '完成第一个长期产品原型', sparkBlue),
      ('5月', '累计阅读达到 100 小时', sparkPurple),
      ('3月', '完成第 30 次规律运动', sparkGreen),
    ];
    return SparkCard(
      child: Column(
        children: [
          for (var index = 0; index < milestones.length; index++)
            _MilestoneRow(
              month: milestones[index].$1,
              title: milestones[index].$2,
              color: milestones[index].$3,
              showLine: index != milestones.length - 1,
            ),
        ],
      ),
    );
  }
}

class _MilestoneRow extends StatelessWidget {
  final String month;
  final String title;
  final Color color;
  final bool showLine;

  const _MilestoneRow({
    required this.month,
    required this.title,
    required this.color,
    required this.showLine,
  });

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 40,
          child: Text(
            month,
            style: const TextStyle(
              color: sparkMuted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(
          width: 30,
          child: Column(
            children: [
              Container(
                width: 9,
                height: 9,
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              if (showLine)
                Expanded(
                  child: Container(
                    width: 1,
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    color: Theme.of(context).dividerColor,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: showLine ? 22 : 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _ReverseAccountingCard extends StatelessWidget {
  final List<_ReverseEntry> entries;

  const _ReverseAccountingCard({required this.entries});

  @override
  Widget build(BuildContext context) => SparkCard(
    child: Column(
      children: [
        for (var index = 0; index < entries.length; index++) ...[
          _ReverseEntryRow(entry: entries[index]),
          if (index != entries.length - 1)
            Divider(height: 24, color: Theme.of(context).dividerColor),
        ],
      ],
    ),
  );
}

class _ReverseEntryRow extends StatelessWidget {
  final _ReverseEntry entry;

  const _ReverseEntryRow({required this.entry});

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    entry.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  entry.saving,
                  style: const TextStyle(
                    color: sparkGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(entry.date, style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
      ),
    ],
  );
}
