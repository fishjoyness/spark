import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';
import 'today_models.dart';

class ActionLogTab extends StatelessWidget {
  final DateTime date;
  final ValueChanged<ValueMatrixEntry>? onMatrixChanged;

  const ActionLogTab({super.key, required this.date, this.onMatrixChanged});

  @override
  Widget build(BuildContext context) {
    final blocks = const [
      ('06:00–08:00', '早餐与当日计划', '早餐与计划'),
      ('08:00–10:00', '联调 Spark 前端', '解决页面状态交互'),
      ('10:00–12:00', '完成价值矩阵', '分析拖动逻辑'),
      ('12:00–14:00', '午休与餐食', '午餐、散步和休息'),
      ('14:00–16:00', '整理产品设计书', '点击记录实际行为'),
      ('16:00–18:00', '测试与修复', '尚未开始'),
      ('18:00–20:00', '晚餐与运动', '尚未记录'),
      ('20:00–22:00', '阅读与每日复盘', '尚未记录'),
      ('22:00–24:00', '夜间学习', '尚未记录'),
      ('00:00–02:00', '收尾与整理', '尚未记录'),
      ('02:00–04:00', '休息', '尚未记录'),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 22),
      children: [
        const Row(
          children: [
            Expanded(
              child: Text(
                '计划',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(width: 7),
            Expanded(
              child: Text(
                '实际',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        for (int i = 0; i < blocks.length; i++)
          _TimeBlock(
            key: ValueKey(blocks[i].$1),
            time: blocks[i].$1,
            planned: blocks[i].$2,
            actual: blocks[i].$3,
            expanded: i == 1,
            onMatrixChanged: onMatrixChanged,
          ),
      ],
    );
  }
}

class _TimeBlock extends StatefulWidget {
  final String time;
  final String planned;
  final String actual;
  final bool expanded;
  final ValueChanged<ValueMatrixEntry>? onMatrixChanged;

  const _TimeBlock({
    super.key,
    required this.time,
    required this.planned,
    required this.actual,
    required this.expanded,
    this.onMatrixChanged,
  });

  @override
  State<_TimeBlock> createState() => _TimeBlockState();
}

class _TimeBlockState extends State<_TimeBlock> {
  late bool expanded = widget.expanded;
  late String plannedText = widget.planned;
  late String actualText = widget.actual;
  final detailsController = TextEditingController();
  double completion = 80;
  double longValue = 8;
  double energy = 1;

  void _notifyMatrix() {
    final title = actualText.trim();
    if (title.isEmpty || title == '尚未记录' || title == '尚未开始') return;
    widget.onMatrixChanged?.call(
      ValueMatrixEntry(
        id: widget.time,
        title: title,
        value: longValue,
        energy: energy,
      ),
    );
  }

  @override
  void dispose() {
    detailsController.dispose();
    super.dispose();
  }

  Future<void> _editNumber({
    required String title,
    required double current,
    required double min,
    required double max,
    required ValueChanged<double> onSaved,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();
    var draft = current.round().toString();
    final result = await showModalBottomSheet<double>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            TextField(
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(signed: true),
              contextMenuBuilder: sparkTextContextMenu,
              onChanged: (value) => draft = value,
              decoration: InputDecoration(
                hintText: '${min.round()} 到 ${max.round()}',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final value = double.tryParse(draft);
                  if (value == null) return;
                  Navigator.pop(context, value.clamp(min, max));
                },
                child: const Text('保存'),
              ),
            ),
          ],
        ),
      ),
    );
    if (result != null && mounted) {
      onSaved(result);
      _notifyMatrix();
    }
  }

  Future<void> _editLogText({required bool planned}) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final initialValue = planned ? plannedText : actualText;
    var draft = initialValue;
    final result = await showModalBottomSheet<String>(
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
                Expanded(
                  child: Text(
                    planned ? '编辑计划' : '编辑实际',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    final value = draft.trim();
                    if (value.isNotEmpty) Navigator.pop(sheetContext, value);
                  },
                  child: const Text('保存'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: initialValue,
              autofocus: true,
              minLines: 2,
              maxLines: 4,
              contextMenuBuilder: sparkTextContextMenu,
              onChanged: (value) => draft = value,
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
    if (result == null || !mounted) return;
    setState(() {
      if (planned) {
        plannedText = result;
      } else {
        actualText = result;
      }
    });
    if (!planned) _notifyMatrix();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.time,
          style: const TextStyle(fontSize: 10.5, color: sparkMuted),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _LogCell(
                text: plannedText,
                planned: true,
                onTap: () => setState(() => expanded = !expanded),
                onEdit: () => _editLogText(planned: true),
              ),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: _LogCell(
                text: actualText,
                planned: false,
                onTap: () => setState(() => expanded = !expanded),
                onEdit: () => _editLogText(planned: false),
              ),
            ),
          ],
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Container(
              padding: const EdgeInsets.fromLTRB(10, 9, 8, 8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(11),
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: detailsController,
                          contextMenuBuilder: sparkTextContextMenu,
                          minLines: 2,
                          maxLines: 4,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(9),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            isDense: true,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 34,
                        height: 34,
                        child: IconButton(
                          tooltip: '保存',
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            FocusManager.instance.primaryFocus?.unfocus();
                            setState(() => expanded = false);
                            _notifyMatrix();
                          },
                          icon: const Icon(
                            Icons.check_rounded,
                            size: 19,
                            color: sparkGreen,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  _InlineMetric(
                    label: '完成度',
                    value: completion,
                    valueText: '${completion.round()}%',
                    min: 0,
                    max: 100,
                    divisions: 10,
                    color: sparkGreen,
                    onChanged: (value) {
                      setState(() => completion = value);
                    },
                    onNumberTap: () => _editNumber(
                      title: '输入完成度',
                      current: completion,
                      min: 0,
                      max: 100,
                      onSaved: (value) {
                        setState(() => completion = value);
                      },
                    ),
                  ),
                  _InlineMetric(
                    label: '长期价值',
                    value: longValue,
                    valueText: '${longValue.round()}',
                    min: 0,
                    max: 10,
                    divisions: 10,
                    color: sparkPurple,
                    onChanged: (value) {
                      setState(() => longValue = value);
                      _notifyMatrix();
                    },
                    onNumberTap: () => _editNumber(
                      title: '输入长期价值',
                      current: longValue,
                      min: 0,
                      max: 10,
                      onSaved: (value) {
                        setState(() => longValue = value);
                      },
                    ),
                  ),
                  _InlineMetric(
                    label: '精力变化',
                    value: energy,
                    valueText: '${energy >= 0 ? '+' : ''}${energy.round()}',
                    min: -5,
                    max: 5,
                    divisions: 10,
                    color: sparkOrange,
                    onChanged: (value) {
                      setState(() => energy = value);
                      _notifyMatrix();
                    },
                    onNumberTap: () => _editNumber(
                      title: '输入精力变化',
                      current: energy,
                      min: -5,
                      max: 5,
                      onSaved: (value) => setState(() => energy = value),
                    ),
                  ),
                ],
              ),
            ),
          ),
          crossFadeState: expanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 160),
        ),
      ],
    ),
  );
}

class _LogCell extends StatelessWidget {
  final String text;
  final bool planned;
  final VoidCallback onTap;
  final VoidCallback onEdit;

  const _LogCell({
    required this.text,
    required this.planned,
    required this.onTap,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(9),
    onTap: onTap,
    child: Container(
      constraints: const BoxConstraints(minHeight: 58),
      padding: const EdgeInsets.fromLTRB(9, 8, 7, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: planned
              ? const Color(0xFFD4D9DA)
              : sparkBlue.withValues(alpha: .16),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              text,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12.5, height: 1.25),
            ),
          ),
          InkWell(
            onTap: onEdit,
            child: const Padding(
              padding: EdgeInsets.only(left: 5, bottom: 8),
              child: Text(
                '编辑',
                style: TextStyle(fontSize: 10.5, color: Color(0xFF526B78)),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _InlineMetric extends StatelessWidget {
  final String label;
  final double value;
  final String valueText;
  final double min;
  final double max;
  final int divisions;
  final Color color;
  final ValueChanged<double> onChanged;
  final VoidCallback onNumberTap;

  const _InlineMetric({
    required this.label,
    required this.value,
    required this.valueText,
    required this.min,
    required this.max,
    required this.divisions,
    required this.color,
    required this.onChanged,
    required this.onNumberTap,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 34,
    child: Row(
      children: [
        SizedBox(
          width: 62,
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ),
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 3,
              activeTrackColor: color.withValues(alpha: .72),
              inactiveTrackColor: color.withValues(alpha: .08),
              thumbColor: color.withValues(alpha: .78),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 11),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ),
        InkWell(
          onTap: onNumberTap,
          borderRadius: BorderRadius.circular(7),
          child: Container(
            width: 38,
            height: 25,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .065),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Text(
              valueText,
              style: TextStyle(
                color: color.withValues(alpha: .82),
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
