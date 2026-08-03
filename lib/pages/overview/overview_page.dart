import 'package:flutter/material.dart';
import 'tab_action_log.dart';
import 'tab_assessment.dart';
import 'tab_long_term.dart';
import 'tab_planning.dart';

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});
  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 4,
    child: Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFDFD),
        elevation: 0,
        title: const Text(
          '\u4eca\u65e5\u6982\u89c8',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('\u5386\u53f2\u590d\u76d8'),
          ),
        ],
        bottom: const TabBar(
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelColor: Color(0xFF242124),
          unselectedLabelColor: Color(0xFF918B8E),
          indicatorColor: Color(0xFF242124),
          tabs: [
            Tab(text: '\u72b6\u6001\u8bc4\u4f30'),
            Tab(text: '\u884c\u52a8\u6e05\u5355'),
            Tab(text: '\u884c\u4e3a\u65e5\u5fd7'),
            Tab(text: '\u6708\u5e74\u89c4\u5212'),
          ],
        ),
      ),
      body: const TabBarView(
        children: [
          TabAssessment(),
          TabPlanning(),
          TabActionLog(),
          TabLongTerm(),
        ],
      ),
    ),
  );
}
