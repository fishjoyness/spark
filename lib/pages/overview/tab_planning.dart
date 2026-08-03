import 'package:flutter/material.dart';

class TabPlanning extends StatefulWidget {
  const TabPlanning({super.key});
  @override
  State<TabPlanning> createState() => _TabPlanningState();
}

class _TabPlanningState extends State<TabPlanning> {
  int selected = 0;
  final periods = const [
    '\u4eca\u5929',
    '\u8fd9\u4e00\u5468',
    '\u8fd9\u4e00\u6708',
    '\u8fd9\u4e00\u5e74',
  ];
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text(
        '\u884c\u52a8\u6e05\u5355',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 12),
      Row(
        children: List.generate(
          periods.length,
          (i) => Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selected = i),
              child: Container(
                margin: const EdgeInsets.only(right: 5),
                padding: const EdgeInsets.symmetric(vertical: 9),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected == i ? const Color(0xFFE7F4FA) : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: selected == i
                        ? const Color(0xFF56AEE0)
                        : const Color(0xFFECE8E8),
                  ),
                ),
                child: Text(
                  periods[i],
                  style: TextStyle(
                    fontSize: 12,
                    color: selected == i
                        ? const Color(0xFF2587B9)
                        : const Color(0xFF918B8E),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 18),
      _TasksCard(period: periods[selected]),
    ],
  );
}

class _TasksCard extends StatelessWidget {
  final String period;
  const _TasksCard({required this.period});
  @override
  Widget build(BuildContext c) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFECE8E8)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$period\u8981\u505a\u7684\u4e8b',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        const _Task(
          '09:00',
          '\u5b8c\u6210\u4ea7\u54c1\u9996\u9875\u7684\u5e03\u5c40',
        ),
        const _Task(
          '14:00',
          '\u6574\u7406\u672c\u5468\u590d\u76d8\u95ee\u9898',
        ),
        const _Task('19:30', '\u9605\u8bfb 30 \u5206\u949f'),
      ],
    ),
  );
}

class _Task extends StatelessWidget {
  final String time, text;
  const _Task(this.time, this.text);
  @override
  Widget build(BuildContext c) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      children: [
        Text(
          time,
          style: const TextStyle(fontSize: 11, color: Color(0xFF918B8E)),
        ),
        const SizedBox(width: 15),
        const Icon(
          Icons.check_box_outline_blank_rounded,
          size: 18,
          color: Color(0xFF918B8E),
        ),
        const SizedBox(width: 9),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
      ],
    ),
  );
}
