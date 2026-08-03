import 'package:flutter/material.dart';

import '../../core/growth_day.dart';
import '../../widgets/common/spark_ui.dart';

class ReportArchivePage extends StatelessWidget {
  final int selectedWeek;

  const ReportArchivePage({super.key, required this.selectedWeek});

  @override
  Widget build(BuildContext context) {
    final currentWeek = sparkWeekOfYear();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('\u6210\u957f\u62a5\u544a'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 2.2,
        ),
        itemCount: currentWeek,
        itemBuilder: (context, index) {
          final week = index + 1;
          final selected = week == selectedWeek;
          return Material(
            color: selected ? sparkBlueSoft : Colors.white,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => Navigator.pop(context, week),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selected
                        ? sparkBlue.withValues(alpha: .24)
                        : Theme.of(context).dividerColor,
                  ),
                ),
                child: Text(
                  '\u7b2c$week\u5468',
                  style: TextStyle(
                    color: selected ? sparkBlue : sparkInk,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
