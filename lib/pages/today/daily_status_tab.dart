import 'dart:async';

import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';
import 'activity_detail_page.dart';

class DailyStatusTab extends StatefulWidget {
  final DateTime date;

  const DailyStatusTab({super.key, required this.date});

  @override
  State<DailyStatusTab> createState() => _DailyStatusTabState();
}

class _DailyStatusTabState extends State<DailyStatusTab> {
  TimeOfDay sleep = const TimeOfDay(hour: 23, minute: 40);
  TimeOfDay wake = const TimeOfDay(hour: 7, minute: 20);
  final custom = <String>[];
  final dietControllers = {
    for (final meal in const ['早餐', '午餐', '晚餐', '加餐'])
      meal: TextEditingController(),
  };
  final dietSaved = <String>{};

  @override
  void dispose() {
    for (final controller in dietControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _pick(bool isSleep) async {
    final value = await showTimePicker(
      context: context,
      initialTime: isSleep ? sleep : wake,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (value != null) setState(() => isSleep ? sleep = value : wake = value);
  }

  Duration get sleepDuration {
    final sleepMinutes = sleep.hour * 60 + sleep.minute;
    final wakeMinutes = wake.hour * 60 + wake.minute;
    var minutes = wakeMinutes - sleepMinutes;
    if (minutes <= 0) minutes += 24 * 60;
    return Duration(minutes: minutes);
  }

  String get sleepDurationText {
    final duration = sleepDuration;
    return '${duration.inHours}h${duration.inMinutes % 60}m';
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(14, 10, 14, 26),
    children: [
      SparkSection(
        title: '睡眠',
        child: SparkCard(
          child: Row(
            children: [
              Expanded(
                child: _TimeField(
                  label: '入睡',
                  value: sleep.format(context),
                  onTap: () => _pick(true),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(Icons.arrow_forward_rounded, size: 16),
              ),
              Expanded(
                child: _TimeField(
                  label: '起床',
                  value: wake.format(context),
                  onTap: () => _pick(false),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                children: [
                  Text(
                    sleepDurationText,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: sparkBlue,
                    ),
                  ),
                  Text('睡眠', style: TextStyle(fontSize: 10, color: sparkMuted)),
                ],
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 14),
      const _ActivityTimer(
        icon: Icons.center_focus_strong_rounded,
        color: sparkBlue,
        label: '今日专注',
        detailHint: '正在投入什么？',
      ),
      const SizedBox(height: 8),
      const _ActivityTimer(
        icon: Icons.directions_run_rounded,
        color: sparkGreen,
        label: '今日运动',
        detailHint: '健身、跑步、骑行或自定义项目',
      ),
      const SizedBox(height: 8),
      const _ActivityTimer(
        icon: Icons.menu_book_outlined,
        color: sparkPurple,
        label: '今日阅读',
        detailHint: '书籍、论文或学习资料',
      ),
      const SizedBox(height: 14),
      SparkSection(
        title: '饮食记录',
        child: SparkCard(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
          child: Column(
            children: [
              for (final meal in dietControllers.keys) ...[
                SizedBox(
                  height: 44,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 38,
                        child: Text(meal, style: const TextStyle(fontSize: 12)),
                      ),
                      Expanded(
                        child: TextField(
                          controller: dietControllers[meal],
                          contextMenuBuilder: sparkTextContextMenu,
                          onChanged: (_) {
                            if (dietSaved.remove(meal)) setState(() {});
                          },
                          decoration: const InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: '保存',
                        visualDensity: VisualDensity.compact,
                        onPressed: () {
                          if (dietControllers[meal]!.text.trim().isEmpty) {
                            return;
                          }
                          FocusManager.instance.primaryFocus?.unfocus();
                          setState(() => dietSaved.add(meal));
                        },
                        icon: Icon(
                          Icons.check_rounded,
                          color: dietSaved.contains(meal)
                              ? sparkGreen
                              : sparkMuted,
                          size: 19,
                        ),
                      ),
                    ],
                  ),
                ),
                if (meal != '加餐') const Divider(height: 1),
              ],
            ],
          ),
        ),
      ),
      const SizedBox(height: 14),
      SparkSection(
        title: '自定义项目',
        trailing: IconButton(
          visualDensity: VisualDensity.compact,
          onPressed: _addMetric,
          icon: const Icon(Icons.add_rounded, color: sparkBlue),
        ),
        child: SparkCard(
          child: custom.isEmpty
              ? InkWell(
                  onTap: _addMetric,
                  child: const SizedBox(
                    height: 28,
                    child: Center(
                      child: Icon(
                        Icons.add_rounded,
                        size: 20,
                        color: sparkMuted,
                      ),
                    ),
                  ),
                )
              : Column(
                  children: [
                    for (var i = 0; i < custom.length; i++) ...[
                      SizedBox(
                        height: 42,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                custom[i],
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 100,
                              child: TextField(
                                textAlign: TextAlign.end,
                                contextMenuBuilder: sparkTextContextMenu,
                                decoration: InputDecoration(
                                  hintText: '记录',
                                  isDense: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (i != custom.length - 1) const Divider(height: 1),
                    ],
                  ],
                ),
        ),
      ),
    ],
  );

  void _addMetric() {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('添加自定义项目'),
        content: TextField(
          controller: controller,
          autofocus: true,
          contextMenuBuilder: sparkTextContextMenu,
          decoration: const InputDecoration(hintText: '例如：冥想、乐器练习'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() => custom.add(controller.text.trim()));
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('添加'),
          ),
        ],
      ),
    );
  }
}

class _TimeField extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;

  const _TimeField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(9),
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7F7),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 10, color: sparkMuted)),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    ),
  );
}

class _ActivityTimer extends StatefulWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String detailHint;

  const _ActivityTimer({
    required this.icon,
    required this.color,
    required this.label,
    required this.detailHint,
  });

  @override
  State<_ActivityTimer> createState() => _ActivityTimerState();
}

class _ActivityTimerState extends State<_ActivityTimer> {
  Timer? timer;
  int seconds = 0;
  int sessionStartedAt = 0;
  bool running = false;
  DateTime? activeStartedAt;
  final sessions = <ActivitySession>[];

  void _startTicker() {
    timer?.cancel();
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => seconds++),
    );
  }

  void toggle() {
    if (running) {
      timer?.cancel();
      final elapsed = seconds - sessionStartedAt;
      final endedAt = DateTime.now();
      final startedAt =
          activeStartedAt ??
          endedAt.subtract(Duration(seconds: elapsed > 0 ? elapsed : 1));
      sessions.insert(
        0,
        ActivitySession(
          startedAt: startedAt,
          endedAt: endedAt,
          duration: endedAt.difference(startedAt),
        ),
      );
      activeStartedAt = null;
    } else {
      sessionStartedAt = seconds;
      activeStartedAt = DateTime.now();
      _startTicker();
    }
    setState(() => running = !running);
  }

  Future<void> _openDetail() async {
    timer?.cancel();
    final result = await Navigator.push<ActivityTimerResult>(
      context,
      MaterialPageRoute(
        builder: (_) => ActivityDetailPage(
          title: widget.label,
          hint: widget.detailHint,
          icon: widget.icon,
          color: widget.color,
          initialSeconds: seconds,
          initialRunning: running,
          initialSessions: sessions,
          initialActiveStartedAt: activeStartedAt,
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(() {
      seconds = result.seconds;
      running = result.running;
      sessions
        ..clear()
        ..addAll(result.sessions);
      activeStartedAt = result.activeStartedAt;
      sessionStartedAt = seconds;
    });
    if (running) _startTicker();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final duration = Duration(seconds: seconds);
    final text =
        '${duration.inHours.toString().padLeft(2, '0')}:'
        '${(duration.inMinutes % 60).toString().padLeft(2, '0')}:'
        '${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
    return Material(
      color: widget.color.withValues(alpha: .07),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: _openDetail,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 9, 9, 9),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: widget.color.withValues(alpha: .11),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(widget.icon, color: widget.color, size: 19),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.label,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      sessions.isEmpty ? '点击查看记录' : '${sessions.length} 次记录',
                      style: const TextStyle(fontSize: 10.5, color: sparkMuted),
                    ),
                  ],
                ),
              ),
              Text(
                text,
                style: TextStyle(
                  color: widget.color,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 7),
              SizedBox(
                height: 32,
                child: FilledButton(
                  onPressed: toggle,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 11),
                    backgroundColor: running ? sparkRose : widget.color,
                    visualDensity: VisualDensity.compact,
                  ),
                  child: Text(running ? '结束' : '开始'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
