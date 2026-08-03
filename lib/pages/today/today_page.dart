import 'dart:async';

import 'package:flutter/material.dart';
import '../../core/growth_day.dart';
import '../../widgets/common/spark_ui.dart';
import 'action_log_tab.dart';
import 'daily_status_tab.dart';
import 'status_assessment_tab.dart';
import 'task_planner_tab.dart';
import 'today_models.dart';

class TodayPage extends StatefulWidget {
  const TodayPage({super.key});
  @override
  State<TodayPage> createState() => _TodayPageState();
}

class _TodayPageState extends State<TodayPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 4, vsync: this);
  DateTime _date = sparkDay();
  DateTime _liveDay = sparkDay();
  Timer? _dayTimer;
  final Map<String, ValueMatrixEntry> _matrixEntries = {};

  @override
  void initState() {
    super.initState();
    _tabs.addListener(_dismissInput);
    _dayTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      final next = sparkDay();
      if (DateUtils.isSameDay(next, _liveDay)) return;
      final wasShowingToday = DateUtils.isSameDay(_date, _liveDay);
      _liveDay = next;
      if (wasShowingToday && mounted) setState(() => _date = next);
    });
  }

  void _dismissInput() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void _updateMatrix(ValueMatrixEntry entry) {
    setState(() => _matrixEntries[entry.id] = entry);
  }

  @override
  void dispose() {
    _tabs.removeListener(_dismissInput);
    _dayTimer?.cancel();
    _dismissInput();
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _openHistory() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: sparkDay(),
      helpText: '\u9009\u62e9\u8981\u56de\u987e\u7684\u4e00\u5929',
      cancelText: '\u53d6\u6d88',
      confirmText: '\u67e5\u770b\u8fd9\u4e00\u5929',
    );
    if (selected != null) setState(() => _date = selected);
  }

  @override
  Widget build(BuildContext context) {
    final isToday = DateUtils.isSameDay(_date, sparkDay());
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isToday ? '\u4eca\u65e5\u6982\u89c8' : '\u5386\u53f2\u56de\u987e',
            ),
            Text(
              '${_date.year}-${_date.month.toString().padLeft(2, '0')}-${_date.day.toString().padLeft(2, '0')}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: sparkMuted,
              ),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: _openHistory,
            icon: const Icon(Icons.calendar_month_outlined, size: 18),
            label: const Text('\u5386\u53f2\u590d\u76d8'),
          ),
          const SizedBox(width: 8),
        ],
        bottom: TabBar(
          controller: _tabs,
          indicator: BoxDecoration(
            color: sparkBlueSoft,
            borderRadius: BorderRadius.circular(10),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          labelColor: const Color(0xFF2F718F),
          unselectedLabelColor: const Color(0xFF5F676B),
          dividerColor: Colors.transparent,
          labelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
          labelPadding: EdgeInsets.zero,
          padding: const EdgeInsets.fromLTRB(12, 3, 12, 7),
          tabs: const [
            Tab(height: 38, text: '\u72b6\u6001\u8bc4\u4f30'),
            Tab(height: 38, text: '\u4efb\u52a1\u89c4\u5212'),
            Tab(height: 38, text: '\u884c\u4e3a\u65e5\u5fd7'),
            Tab(height: 38, text: '\u6bcf\u65e5\u72b6\u6001'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          StatusAssessmentTab(
            date: _date,
            matrixEntries: _matrixEntries.values.toList(growable: false),
          ),
          TaskPlannerTab(date: _date),
          ActionLogTab(date: _date, onMatrixChanged: _updateMatrix),
          DailyStatusTab(date: _date),
        ],
      ),
    );
  }
}
