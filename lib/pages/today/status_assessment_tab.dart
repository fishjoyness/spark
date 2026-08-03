import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';
import 'today_models.dart';

class StatusAssessmentTab extends StatefulWidget {
  final DateTime date;
  final List<ValueMatrixEntry> matrixEntries;

  const StatusAssessmentTab({
    super.key,
    required this.date,
    this.matrixEntries = const [],
  });

  @override
  State<StatusAssessmentTab> createState() => _StatusAssessmentTabState();
}

class _StatusAssessmentTabState extends State<StatusAssessmentTab> {
  final _scores = <String, double>{
    '健康 Health': 6,
    '工作 Work': 7,
    '恢复 Play': 5,
    '连接 Link': 8,
  };

  static const _scoreColors = {
    '健康 Health': sparkGreen,
    '工作 Work': sparkBlue,
    '恢复 Play': sparkOrange,
    '连接 Link': sparkPurple,
  };

  double get _average =>
      _scores.values.reduce((a, b) => a + b) / _scores.length;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(14, 10, 14, 22),
    children: [
      SparkSection(
        title: 'HWPL 状态',
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: sparkBlueSoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '${_average.toStringAsFixed(1)} / 10',
            style: const TextStyle(
              color: Color(0xFF397B99),
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ),
        child: SparkCard(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
          child: Column(
            children: [
              for (final entry in _scores.entries)
                _CompactScoreRow(
                  label: entry.key,
                  value: entry.value,
                  color: _scoreColors[entry.key]!,
                  onChanged: (value) {
                    setState(() => _scores[entry.key] = value);
                  },
                ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 15),
      SparkSection(
        title: '复盘与改进',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            _ReviewInput(
              color: sparkGreen,
              background: sparkGreenSoft,
              title: 'Keep  保持',
              initial: '按计划推进今天的核心任务',
            ),
            SizedBox(height: 7),
            _ReviewInput(
              color: sparkPurple,
              background: sparkPurpleSoft,
              title: 'Improve  改进',
              initial: '资料与代码频繁切换，专注被打断',
            ),
            SizedBox(height: 7),
            _ReviewInput(
              color: sparkRose,
              background: Color(0xFFF9EEEE),
              title: 'Stop  停止',
              initial: '疲惫时反复打开消息软件',
            ),
            SizedBox(height: 7),
            _ReviewInput(
              color: sparkBlue,
              background: sparkBlueSoft,
              title: 'Start  开始',
              initial: '困倦时散步十分钟再继续',
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      SparkSection(
        title: '价值矩阵',
        child: SparkCard(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
          child: _ValueMatrix(entries: widget.matrixEntries),
        ),
      ),
    ],
  );
}

class _CompactScoreRow extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  final ValueChanged<double> onChanged;

  const _CompactScoreRow({
    required this.label,
    required this.value,
    required this.color,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 39,
    child: Row(
      children: [
        SizedBox(
          width: 82,
          child: Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: color,
              inactiveTrackColor: color.withValues(alpha: .13),
              thumbColor: color,
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6.5),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
            ),
            child: Slider(
              value: value,
              min: 0,
              max: 10,
              onChanged: (next) => onChanged(next.roundToDouble()),
            ),
          ),
        ),
        SizedBox(
          width: 24,
          child: Text(
            '${value.round()}',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}

class _ReviewInput extends StatefulWidget {
  final Color color;
  final Color background;
  final String title;
  final String initial;

  const _ReviewInput({
    required this.color,
    required this.background,
    required this.title,
    required this.initial,
  });

  @override
  State<_ReviewInput> createState() => _ReviewInputState();
}

class _ReviewInputState extends State<_ReviewInput> {
  late String value = widget.initial;

  Future<void> _edit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    var draft = value;
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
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
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(fontSize: 17),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(sheetContext, draft.trim()),
                  child: const Text('保存'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: value,
              autofocus: true,
              minLines: 3,
              maxLines: 5,
              contextMenuBuilder: sparkTextContextMenu,
              onChanged: (next) => draft = next,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
      ),
    );
    if (!mounted || result == null || result.isEmpty) return;
    setState(() => value = result);
  }

  @override
  Widget build(BuildContext context) => Material(
    color: widget.background,
    borderRadius: BorderRadius.circular(11),
    child: InkWell(
      onTap: _edit,
      borderRadius: BorderRadius.circular(11),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(11, 8, 11, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: TextStyle(color: widget.color, fontSize: 11.5),
            ),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 13.5)),
          ],
        ),
      ),
    ),
  );
}

class _ValueMatrix extends StatelessWidget {
  final List<ValueMatrixEntry> entries;

  const _ValueMatrix({required this.entries});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox(
        height: 205,
        child: LayoutBuilder(
          builder: (context, box) => Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(painter: const _MatrixPainter()),
              ),
              const Positioned(left: 5, top: 4, child: _AxisLabel('补充精力')),
              const Positioned(left: 5, bottom: 4, child: _AxisLabel('消耗精力')),
              const Positioned(left: 5, top: 96, child: _AxisLabel('低价值')),
              const Positioned(right: 5, top: 96, child: _AxisLabel('高价值')),
              for (var i = 0; i < entries.length; i++)
                Positioned(
                  left: (entries[i].value / 10) * (box.maxWidth - 24),
                  top: ((5 - entries[i].energy) / 10) * (box.maxHeight - 24),
                  child: Tooltip(
                    message: entries[i].title,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: _matrixColor(i),
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      if (entries.isEmpty)
        const Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text(
            '完成行为日志后，记录会出现在这里',
            style: TextStyle(fontSize: 11, color: sparkMuted),
          ),
        ),
      if (entries.isNotEmpty) const Divider(height: 16),
      for (var i = 0; i < entries.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Row(
            children: [
              CircleAvatar(
                radius: 7,
                backgroundColor: _matrixColor(i),
                child: Text(
                  '${i + 1}',
                  style: const TextStyle(fontSize: 8, color: Colors.white),
                ),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  entries[i].title,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ),
    ],
  );

  Color _matrixColor(int index) => const [
    sparkPurple,
    sparkOrange,
    Color(0xFF8FA7B2),
    sparkGreen,
  ][index % 4];
}

class _AxisLabel extends StatelessWidget {
  final String text;

  const _AxisLabel(this.text);

  @override
  Widget build(BuildContext context) =>
      Text(text, style: const TextStyle(fontSize: 9.5, color: sparkMuted));
}

class _MatrixPainter extends CustomPainter {
  const _MatrixPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = const Color(0xFFE2E7E8)
      ..strokeWidth = 1;
    final fill = Paint()..color = sparkBlue.withValues(alpha: .025);
    canvas.drawRect(
      Rect.fromLTWH(size.width / 2, 0, size.width / 2, size.height / 2),
      fill,
    );
    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      line,
    );
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      line,
    );
    canvas.drawRect(Offset.zero & size, line..style = PaintingStyle.stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
