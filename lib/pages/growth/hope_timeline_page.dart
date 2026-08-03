import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';

class HopeTimelinePage extends StatefulWidget {
  const HopeTimelinePage({super.key});

  @override
  State<HopeTimelinePage> createState() => _HopeTimelinePageState();
}

class _HopeTimelinePageState extends State<HopeTimelinePage> {
  final List<({int age, String title})> goals = [
    (age: 0, title: '\u5f00\u59cb\u8ba4\u8bc6\u8fd9\u4e2a\u4e16\u754c'),
    (age: 22, title: '\u5b8c\u6210\u5927\u5b66\u751f\u6d3b'),
    (
      age: 25,
      title:
          '\u62e5\u6709\u4e00\u9879\u613f\u610f\u957f\u671f\u6295\u5165\u7684\u4e8b\u4e1a',
    ),
    (
      age: 30,
      title:
          '\u5efa\u7acb\u7a33\u5b9a\u3001\u81ea\u7531\u7684\u751f\u6d3b\u8282\u594f',
    ),
  ];

  Future<void> _addGoal() async {
    final ageController = TextEditingController();
    final titleController = TextEditingController();
    final result = await showModalBottomSheet<({int age, String title})>(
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
                  onPressed: () {
                    final age = int.tryParse(ageController.text);
                    final title = titleController.text.trim();
                    if (age == null || title.isEmpty) return;
                    Navigator.pop(sheetContext, (age: age, title: title));
                  },
                  child: const Text('\u4fdd\u5b58'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 86,
                  child: TextField(
                    controller: ageController,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: '\u5e74\u9f84',
                      suffixText: '\u5c81',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: titleController,
                    minLines: 2,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText:
                          '\u5e0c\u671b\u90a3\u65f6\u7684\u4f60\u662f\u4ec0\u4e48\u6837\u5b50\uff1f',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    if (result == null) return;
    setState(() {
      goals.add(result);
      goals.sort((a, b) => a.age.compareTo(b.age));
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      centerTitle: true,
      title: const Text('\u5e0c\u671b\u7684\u4eba\u751f\u8f74'),
      actions: [
        IconButton(
          tooltip: '\u6dfb\u52a0\u8282\u70b9',
          onPressed: _addGoal,
          icon: const Icon(Icons.add_rounded, size: 21),
        ),
        const SizedBox(width: 6),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
      children: [
        for (var index = 0; index < goals.length; index++)
          _HopeNode(
            age: goals[index].age,
            title: goals[index].title,
            last: index == goals.length - 1,
          ),
      ],
    ),
  );
}

class _HopeNode extends StatelessWidget {
  final int age;
  final String title;
  final bool last;

  const _HopeNode({required this.age, required this.title, required this.last});

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 52,
          child: Text(
            '$age\u5c81',
            style: const TextStyle(
              color: sparkBlue,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(
          width: 18,
          child: Column(
            children: [
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(top: 4),
                decoration: const BoxDecoration(
                  color: sparkBlue,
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
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            ),
          ),
        ),
      ],
    ),
  );
}
