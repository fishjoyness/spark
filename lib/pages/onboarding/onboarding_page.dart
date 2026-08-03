import 'package:flutter/material.dart';

import '../../core/growth_profile.dart';
import '../../widgets/common/spark_ui.dart';

class OnboardingPage extends StatefulWidget {
  final Future<void> Function(GrowthProfile profile) onComplete;

  const OnboardingPage({super.key, required this.onComplete});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final futureSelf = TextEditingController();
  final desiredChange = TextEditingController();
  final Set<String> commitments = {};
  int step = 0;
  bool saving = false;

  static const options = [
    ('阅读', Icons.menu_book_outlined),
    ('运动', Icons.directions_run_rounded),
    ('专业学习', Icons.school_outlined),
    ('写作', Icons.edit_note_rounded),
    ('早睡', Icons.bedtime_outlined),
    ('陪伴家人', Icons.people_outline_rounded),
    ('创作', Icons.palette_outlined),
    ('学习语言', Icons.translate_rounded),
  ];

  @override
  void dispose() {
    futureSelf.dispose();
    desiredChange.dispose();
    super.dispose();
  }

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> next() async {
    FocusScope.of(context).unfocus();
    if (step == 1 && futureSelf.text.trim().isEmpty) {
      message('先写下一点真实的期待，不需要很完整');
      return;
    }
    if (step == 2 && commitments.length != 3) {
      message('请选择三件真正愿意长期坚持的事情');
      return;
    }
    if (step == 3 && desiredChange.text.trim().isEmpty) {
      message('写下现在最希望改变的一件事情');
      return;
    }
    if (step < 4) {
      setState(() => step++);
      return;
    }
    setState(() => saving = true);
    await widget.onComplete(
      GrowthProfile(
        futureSelf: futureSelf.text.trim(),
        commitments: commitments.toList(),
        desiredChange: desiredChange.text.trim(),
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          if (step > 0 && step < 4)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 7, 20, 0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => setState(() => step--),
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: step / 3,
                        minHeight: 4,
                        backgroundColor: sparkBlueSoft,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('$step / 3'),
                ],
              ),
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 26, 24, 18),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.sizeOf(context).height - 180,
                ),
                child: _page(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 6, 24, 22),
            child: SizedBox(
              width: double.infinity,
              height: 46,
              child: FilledButton(
                onPressed: saving ? null : next,
                style: FilledButton.styleFrom(backgroundColor: sparkBlue),
                child: saving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        step == 0
                            ? '开始建立成长档案'
                            : step == 4
                            ? '进入今天'
                            : '继续',
                      ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _page() {
    if (step == 0) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/spark_mark.png', width: 90, height: 90),
          const SizedBox(height: 18),
          const Text(
            '欢迎来到 Spark',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 7),
          const Text(
            '认真度过今天，让时间留下成长。',
            style: TextStyle(fontSize: 15, color: sparkMuted),
          ),
          const SizedBox(height: 26),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
            decoration: BoxDecoration(
              color: sparkBlueSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('三个问题'),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 7),
                  child: Text('·', style: TextStyle(color: sparkMuted)),
                ),
                Text('大约两分钟'),
              ],
            ),
          ),
        ],
      );
    }
    if (step == 1) {
      return _Question(
        index: '01  ·  方向',
        title: '未来一年，你最希望成为怎样的人？',
        note: '不需要写成目标，只要写下你真正想靠近的样子。',
        child: TextField(
          key: const ValueKey('future-self-input'),
          controller: futureSelf,
          autofocus: true,
          minLines: 4,
          maxLines: 7,
          decoration: const InputDecoration(
            hintText: '例如：成为能独立完成产品，也能照顾好身体的人',
            border: OutlineInputBorder(),
          ),
        ),
      );
    }
    if (step == 2) {
      return _Question(
        index: '02  ·  坚持',
        title: '未来一年，你最希望长期坚持哪三件事情？',
        note: '只选三件。它们是成长方向，不会变成强制打卡。',
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in options)
              FilterChip(
                showCheckmark: false,
                selectedColor: sparkBlueSoft,
                avatar: Icon(option.$2, size: 17),
                label: Text(option.$1),
                selected: commitments.contains(option.$1),
                onSelected: (selected) {
                  if (selected && commitments.length >= 3) {
                    message('最多选择三件事情');
                    return;
                  }
                  setState(
                    () => selected
                        ? commitments.add(option.$1)
                        : commitments.remove(option.$1),
                  );
                },
              ),
          ],
        ),
      );
    }
    if (step == 3) {
      return _Question(
        index: '03  ·  改变',
        title: '你现在最希望改变什么？',
        note: '这会帮助 Spark 理解你从哪里开始。',
        child: TextField(
          key: const ValueKey('desired-change-input'),
          controller: desiredChange,
          autofocus: true,
          minLines: 4,
          maxLines: 7,
          decoration: const InputDecoration(
            hintText: '例如：改善睡眠和时间使用方式',
            border: OutlineInputBorder(),
          ),
        ),
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.auto_awesome_rounded, size: 48, color: sparkBlue),
        const SizedBox(height: 13),
        const Text(
          '成长档案已经建立',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 7),
        const Text('从今天开始，慢慢认识自己。', style: TextStyle(color: sparkMuted)),
        const SizedBox(height: 19),
        SparkCard(
          child: Column(
            children: [
              _Summary(label: '想成为', value: futureSelf.text),
              const Divider(height: 18),
              _Summary(label: '长期坚持', value: commitments.join(' · ')),
              const Divider(height: 18),
              _Summary(label: '想改变', value: desiredChange.text),
            ],
          ),
        ),
        const SizedBox(height: 17),
        const Text(
          '第一天不会生成 AI 报告。Spark 会先整理事实，等时间形成真正的规律。',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: sparkMuted, height: 1.4),
        ),
      ],
    );
  }
}

class _Question extends StatelessWidget {
  final String index;
  final String title;
  final String note;
  final Widget child;

  const _Question({
    required this.index,
    required this.title,
    required this.note,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        index,
        style: const TextStyle(color: sparkBlue, fontWeight: FontWeight.w500),
      ),
      const SizedBox(height: 11),
      Text(
        title,
        style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w500),
      ),
      const SizedBox(height: 7),
      Text(note, style: const TextStyle(color: sparkMuted)),
      const SizedBox(height: 23),
      child,
    ],
  );
}

class _Summary extends StatelessWidget {
  final String label;
  final String value;

  const _Summary({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 66,
        child: Text(label, style: const TextStyle(color: sparkMuted)),
      ),
      Expanded(
        child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
    ],
  );
}
