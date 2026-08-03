import 'package:flutter/material.dart';
import '../../widgets/common/spark_ui.dart';

class TaskPlannerTab extends StatefulWidget {
  final DateTime date;
  const TaskPlannerTab({super.key, required this.date});
  @override
  State<TaskPlannerTab> createState() => _TaskPlannerTabState();
}

class _TaskPlannerTabState extends State<TaskPlannerTab> {
  int period = 0;
  final coreDone = [true, false, false, false];
  final coreTitles = [
    '\u5b8c\u6210 Spark \u4eca\u65e5\u9875\u91cd\u6784',
    '\u63a8\u8fdb\u540e\u7aef\u63a5\u53e3\u6d4b\u8bd5',
    '\u6574\u7406\u957f\u671f\u6210\u957f\u6307\u6807',
    '\u8fd0\u52a8 40 \u5206\u949f',
  ];
  final reminders = [false, true, false];
  final reminderTitles = [
    '\u5e26\u82f1\u8bed\u4e66',
    '\u9886\u53d6\u5feb\u9012',
    '\u56de\u590d\u90ae\u4ef6',
  ];
  final inboxItems = <({String title, String reminder, bool done})>[
    (
      title:
          '\u5c1d\u8bd5\u628a\u8bed\u97f3\u8f93\u5165\u63a5\u5165\u4efb\u52a1\u521b\u5efa',
      reminder: '\u4e0b\u5468\u89c4\u5212\u65f6',
      done: false,
    ),
    (
      title: '\u7814\u7a76\u7cfb\u7edf\u65e5\u5386\u540c\u6b65',
      reminder: '\u672c\u6708\u5185',
      done: false,
    ),
  ];
  DateTime inboxReminder = DateTime.now().add(const Duration(days: 1));
  final labels = const [
    '\u4eca\u5929',
    '\u672c\u5468',
    '\u672c\u6708',
    '\u672c\u5e74',
  ];

  int get completed => coreDone.where((e) => e).length;
  double get rate => completed / coreDone.length;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(14, 10, 14, 22),
    children: [
      Row(
        children: List.generate(
          labels.length,
          (i) => Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: i == labels.length - 1 ? 0 : 6),
              child: ChoiceChip(
                showCheckmark: false,
                selectedColor: sparkBlueSoft,
                backgroundColor: const Color(0xFFF3F5F5),
                side: BorderSide.none,
                visualDensity: const VisualDensity(vertical: -3),
                label: SizedBox(
                  width: double.infinity,
                  child: Text(labels[i], textAlign: TextAlign.center),
                ),
                labelStyle: TextStyle(
                  color: period == i ? const Color(0xFF397B99) : sparkMuted,
                  fontWeight: period == i ? FontWeight.w600 : FontWeight.w400,
                ),
                selected: period == i,
                onSelected: (_) => setState(() => period = i),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 10),
      SparkCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${labels[period]}\u6574\u4f53\u5b8c\u6210\u7387',
                  ),
                ),
                Text(
                  '${(rate * 100).round()}%  ($completed/${coreDone.length})',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: rate,
              minHeight: 6,
              color: sparkGreen,
              backgroundColor: const Color(0xFFE9EAE8),
              borderRadius: BorderRadius.circular(8),
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      SparkSection(
        title: '\u6838\u5fc3\u4efb\u52a1\u6e05\u5355',
        trailing: IconButton(
          onPressed: () => _newItem(
            context,
            '\u65b0\u5efa\u6838\u5fc3\u4efb\u52a1',
            (value) => setState(() {
              coreTitles.add(value);
              coreDone.add(false);
            }),
          ),
          icon: const Icon(Icons.add_rounded, color: sparkBlue, size: 20),
        ),
        child: SparkCard(
          child: Column(
            children: [
              for (int i = 0; i < coreDone.length; i++)
                _CheckRow(
                  value: coreDone[i],
                  title: coreTitles[i],
                  subtitle: i == 0
                      ? '\u957f\u671f\u9879\u76ee \u00b7 Spark 1.0'
                      : null,
                  onChanged: (value) => setState(() => coreDone[i] = value),
                ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 14),
      SparkSection(
        title: '\u4e0d\u8981\u5fd8\u8bb0',
        trailing: IconButton(
          key: const ValueKey('add-reminder'),
          onPressed: () => _newItem(
            context,
            '\u65b0\u5efa\u63d0\u9192',
            (value) => setState(() {
              reminderTitles.add(value);
              reminders.add(false);
            }),
          ),
          icon: const Icon(Icons.add_rounded, color: sparkBlue, size: 20),
        ),
        child: SparkCard(
          child: Column(
            children: [
              for (int i = 0; i < reminders.length; i++)
                _CheckRow(
                  value: reminders[i],
                  title: reminderTitles[i],
                  onChanged: (value) => setState(() => reminders[i] = value),
                ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 14),
      SparkSection(
        title: '\u672a\u6765\u6536\u4ef6\u7bb1',
        trailing: IconButton(
          tooltip: '\u5199\u5165\u672a\u6765\u6536\u4ef6\u7bb1',
          onPressed: _openInboxComposer,
          icon: const Icon(Icons.add_rounded, color: sparkBlue, size: 20),
        ),
        child: SparkCard(
          child: Column(
            children: [
              for (var i = 0; i < inboxItems.length; i++) ...[
                _CheckRow(
                  value: inboxItems[i].done,
                  title: inboxItems[i].title,
                  subtitle: inboxItems[i].reminder,
                  onChanged: (value) {
                    setState(() {
                      inboxItems[i] = (
                        title: inboxItems[i].title,
                        reminder: inboxItems[i].reminder,
                        done: value,
                      );
                    });
                  },
                ),
                if (i != inboxItems.length - 1) const Divider(height: 1),
              ],
            ],
          ),
        ),
      ),
    ],
  );

  String _formatReminder(DateTime date) =>
      '${date.month}\u6708${date.day}\u65e5';

  Future<void> _openInboxComposer() async {
    final controller = TextEditingController();
    var reminder = inboxReminder;
    final result =
        await showModalBottomSheet<({String title, DateTime reminder})>(
          context: context,
          isScrollControlled: true,
          backgroundColor: Theme.of(context).colorScheme.surface,
          builder: (sheetContext) => StatefulBuilder(
            builder: (context, setSheetState) => Padding(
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
                          '\u672a\u6765\u6536\u4ef6\u7bb1',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          final value = controller.text.trim();
                          if (value.isEmpty) return;
                          Navigator.pop(sheetContext, (
                            title: value,
                            reminder: reminder,
                          ));
                        },
                        child: const Text(
                          '\u4fdd\u5b58',
                          style: TextStyle(
                            color: Color(0xFF287B9F),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller,
                    autofocus: true,
                    minLines: 3,
                    maxLines: 5,
                    contextMenuBuilder: sparkTextContextMenu,
                    decoration: const InputDecoration(
                      hintText: '\u51c6\u5907\u505a\u4ec0\u4e48\uff1f',
                      hintStyle: TextStyle(color: Color(0xFFB0B5B8)),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () async {
                      final value = await showDatePicker(
                        context: context,
                        initialDate: reminder,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(
                          const Duration(days: 3650),
                        ),
                      );
                      if (value != null) {
                        setSheetState(() => reminder = value);
                      }
                    },
                    child: SizedBox(
                      height: 42,
                      child: Row(
                        children: [
                          const Text(
                            '\u63d0\u9192',
                            style: TextStyle(color: sparkMuted),
                          ),
                          const Spacer(),
                          Text(_formatReminder(reminder)),
                          const SizedBox(width: 3),
                          const Icon(
                            Icons.chevron_right_rounded,
                            size: 17,
                            color: sparkMuted,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
    if (result == null) return;
    setState(() {
      inboxReminder = result.reminder;
      inboxItems.insert(0, (
        title: result.title,
        reminder: '${_formatReminder(result.reminder)} \u63d0\u9192',
        done: false,
      ));
    });
  }

  Future<void> _newItem(
    BuildContext context,
    String title,
    ValueChanged<String> onSaved,
  ) async {
    final controller = TextEditingController();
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
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    final value = controller.text.trim();
                    if (value.isNotEmpty) Navigator.pop(sheetContext, value);
                  },
                  child: const Text(
                    '\u4fdd\u5b58',
                    style: TextStyle(
                      color: Color(0xFF287B9F),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              autofocus: true,
              minLines: 3,
              maxLines: 5,
              contextMenuBuilder: sparkTextContextMenu,
              decoration: const InputDecoration(
                hintText: '\u672a\u586b\u5199',
                hintStyle: TextStyle(color: Color(0xFFB0B5B8)),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
      ),
    );
    if (result != null) onSaved(result);
  }
}

class _CheckRow extends StatelessWidget {
  final bool value;
  final String title;
  final String? subtitle;
  final ValueChanged<bool> onChanged;
  const _CheckRow({
    required this.value,
    required this.title,
    this.subtitle,
    required this.onChanged,
  });
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    dense: true,
    minVerticalPadding: 4,
    visualDensity: const VisualDensity(vertical: -3),
    leading: InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 21,
        height: 21,
        decoration: BoxDecoration(
          color: value ? sparkGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: value ? sparkGreen : sparkMuted),
        ),
        child: value
            ? const Icon(Icons.check_rounded, size: 15, color: Colors.white)
            : null,
      ),
    ),
    title: Text(
      title,
      style: TextStyle(
        color: value ? sparkGreen : sparkInk,
        fontWeight: value ? FontWeight.w600 : FontWeight.w400,
      ),
    ),
    subtitle: subtitle == null ? null : Text(subtitle!),
    onTap: () => onChanged(!value),
  );
}
