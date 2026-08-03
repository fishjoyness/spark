import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';
import 'decision_models.dart';

class DecisionDetailPage extends StatefulWidget {
  final DecisionRecord record;
  final ValueChanged<DecisionRecord>? onChanged;

  const DecisionDetailPage({super.key, required this.record, this.onChanged});

  @override
  State<DecisionDetailPage> createState() => _DecisionDetailPageState();
}

class _DecisionDetailPageState extends State<DecisionDetailPage> {
  late List<DecisionReflection> _reflections;
  late List<FutureMessage> _futureMessages;
  late final TextEditingController _finalDecisionController;
  bool _finalSaved = false;

  @override
  void initState() {
    super.initState();
    _reflections = [...widget.record.reflections];
    _futureMessages = [...widget.record.futureMessages];
    _finalDecisionController = TextEditingController(
      text: widget.record.finalChoice ?? '',
    );
    _finalSaved = widget.record.finalChoice?.isNotEmpty == true;
  }

  @override
  void dispose() {
    _finalDecisionController.dispose();
    super.dispose();
  }

  void _notifyChanged({String? finalChoice, DecisionStatus? status}) {
    widget.onChanged?.call(
      widget.record.copyWith(
        status: status,
        finalChoice: finalChoice,
        reflections: _reflections,
        futureMessages: _futureMessages,
      ),
    );
  }

  void _saveFinalDecision() {
    final value = _finalDecisionController.text.trim();
    if (value.isEmpty) return;
    setState(() => _finalSaved = true);
    _notifyChanged(finalChoice: value, status: DecisionStatus.decided);
    FocusScope.of(context).unfocus();
  }

  void _openAnalysis(String title, Color color, Widget child) {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            _DecisionAnalysisPage(title: title, color: color, child: child),
      ),
    );
  }

  Future<void> _addReflection() async {
    var draft = '';
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('补充一条思考', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            TextField(
              autofocus: true,
              minLines: 4,
              maxLines: 8,
              onChanged: (value) => draft = value,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final value = draft.trim();
                  if (value.isNotEmpty) Navigator.pop(context, value);
                },
                child: const Text('保存思考'),
              ),
            ),
          ],
        ),
      ),
    );
    if (result == null || !mounted) return;
    setState(() {
      _reflections.insert(
        0,
        DecisionReflection(content: result, date: '今天 · 刚刚'),
      );
    });
    _notifyChanged();
  }

  Future<void> _addFutureMessage() async {
    var draft = '';
    var delivery = '三个月后';
    final result = await showModalBottomSheet<FutureMessage>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20,
            0,
            20,
            MediaQuery.viewInsetsOf(context).bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('写给未来的自己', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              TextField(
                autofocus: true,
                minLines: 4,
                maxLines: 8,
                onChanged: (value) => draft = value,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final value in ['三个月后', '一年后', '三年后'])
                    ChoiceChip(
                      label: Text(value),
                      selected: delivery == value,
                      onSelected: (_) {
                        setSheetState(() => delivery = value);
                      },
                    ),
                ],
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    final value = draft.trim();
                    if (value.isEmpty) return;
                    Navigator.pop(
                      context,
                      FutureMessage(content: value, delivery: delivery),
                    );
                  },
                  child: const Text('封存未来留言'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (result == null || !mounted) return;
    setState(() => _futureMessages.insert(0, result));
    _notifyChanged();
  }

  @override
  Widget build(BuildContext context) {
    final record = widget.record;
    return Scaffold(
      appBar: AppBar(
        title: const Text('决策详情'),
        actions: [
          IconButton(
            tooltip: '更多操作',
            onPressed: () {
              showModalBottomSheet<void>(
                context: context,
                showDragHandle: true,
                builder: (context) => SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.archive_outlined),
                        title: const Text('归档这项决策'),
                        onTap: () => Navigator.pop(context),
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.redAccent,
                        ),
                        title: const Text(
                          '删除决策',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                        onTap: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              );
            },
            icon: const Icon(Icons.more_horiz_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
        children: [
          _DecisionHeader(record: record),
          if (record.status == DecisionStatus.cooling) ...[
            const SizedBox(height: 14),
            _CoolingCard(remaining: record.coolingRemaining),
          ],
          const SizedBox(height: 24),
          SparkSection(
            title: '问题本身',
            child: SparkCard(
              child: Column(
                children: [
                  _QuestionFact(label: '为什么', value: record.whyNow),
                  Divider(height: 18, color: Theme.of(context).dividerColor),
                  _QuestionFact(label: '不行动', value: record.noAction),
                  Divider(height: 18, color: Theme.of(context).dividerColor),
                  _QuestionFact(label: '影响', value: record.horizon),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          SparkSection(
            title: '结构化思考',
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 2.45,
              children: [
                _AnalysisCompactTile(
                  color: sparkBlue,
                  title: '第一性原理',
                  onTap: () => _openAnalysis(
                    '第一性原理',
                    sparkBlue,
                    const _FirstPrinciplesPanel(),
                  ),
                ),
                _AnalysisCompactTile(
                  color: sparkPurple,
                  title: '认知偏差',
                  onTap: () => _openAnalysis(
                    '认知偏差',
                    sparkPurple,
                    const _BiasCheckPanel(),
                  ),
                ),
                _AnalysisCompactTile(
                  color: sparkOrange,
                  title: '博弈分析',
                  onTap: () => _openAnalysis(
                    '博弈分析',
                    sparkOrange,
                    const _GameAnalysisPanel(),
                  ),
                ),
                _AnalysisCompactTile(
                  color: sparkGreen,
                  title: '未来模拟器',
                  onTap: () => _openAnalysis(
                    '未来模拟器',
                    sparkGreen,
                    const _FutureSimulatorPanel(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SparkSection(
            title: '思考记录',
            trailing: IconButton(
              tooltip: '补充思考',
              onPressed: _addReflection,
              icon: const Icon(Icons.add_rounded, size: 20),
            ),
            child: _ReflectionCard(
              reflections: _reflections,
              onAdd: _addReflection,
            ),
          ),
          const SizedBox(height: 18),
          SparkSection(
            title: '未来留言',
            trailing: IconButton(
              tooltip: '添加未来留言',
              onPressed: _addFutureMessage,
              icon: const Icon(Icons.add_rounded, size: 20),
            ),
            child: _FutureMessagesCard(
              messages: _futureMessages,
              onAdd: _addFutureMessage,
            ),
          ),
          const SizedBox(height: 18),
          SparkSection(
            title: '最终决定',
            child: SparkCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _finalDecisionController,
                      minLines: 2,
                      maxLines: 4,
                      onChanged: (_) {
                        if (_finalSaved) setState(() => _finalSaved = false);
                      },
                      decoration: const InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: '保存最终决定',
                    onPressed: _saveFinalDecision,
                    icon: Icon(
                      Icons.check_circle_rounded,
                      size: 21,
                      color: _finalSaved ? sparkGreen : sparkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DecisionHeader extends StatelessWidget {
  final DecisionRecord record;

  const _DecisionHeader({required this.record});

  @override
  Widget build(BuildContext context) {
    final status = record.status;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 13),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Theme.of(
            context,
          ).colorScheme.outlineVariant.withValues(alpha: .6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                status.label,
                style: TextStyle(
                  color: status.color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                record.createdAt,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            record.title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 5),
          Text(
            '影响 ${record.horizon}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _CoolingCard extends StatelessWidget {
  final String remaining;

  const _CoolingCard({required this.remaining});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: sparkOrange.withValues(alpha: .075),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '还剩 $remaining',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _QuestionFact extends StatelessWidget {
  final String label;
  final String value;

  const _QuestionFact({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 56,
        child: Text(label, style: Theme.of(context).textTheme.labelMedium),
      ),
      Expanded(child: Text(value)),
    ],
  );
}

class _AnalysisCompactTile extends StatelessWidget {
  final Color color;
  final String title;
  final VoidCallback onTap;

  const _AnalysisCompactTile({
    required this.color,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Material(
    color: color.withValues(alpha: .085),
    borderRadius: BorderRadius.circular(11),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(11),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: color.withValues(alpha: .18)),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(
          title,
          style: TextStyle(color: color, fontWeight: FontWeight.w500),
        ),
      ),
    ),
  );
}

class _DecisionAnalysisPage extends StatelessWidget {
  final String title;
  final Color color;
  final Widget child;

  const _DecisionAnalysisPage({
    required this.title,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      centerTitle: true,
      title: Text(
        title,
        style: TextStyle(color: color, fontWeight: FontWeight.w500),
      ),
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
      children: [child],
    ),
  );
}

class _FirstPrinciplesPanel extends StatelessWidget {
  const _FirstPrinciplesPanel();

  @override
  Widget build(BuildContext context) => const Column(
    children: [
      _ThinkingPrompt(title: '哪些是已经发生且无法改变的客观事实？', hint: '只写可以被验证的事实……'),
      SizedBox(height: 12),
      _ThinkingPrompt(title: '哪些只是我的推测？', hint: '区分担心、假设和真正发生的事情……'),
      SizedBox(height: 12),
      _ThinkingPrompt(title: '拿掉他人的意见后，我真正重视什么？', hint: '写下属于自己的底层判断……'),
    ],
  );
}

class _ThinkingPrompt extends StatelessWidget {
  final String title;
  final String hint;

  const _ThinkingPrompt({required this.title, required this.hint});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
      const SizedBox(height: 7),
      TextField(
        minLines: 2,
        maxLines: 4,
        decoration: InputDecoration(
          hintText: hint,
          isDense: true,
          border: const OutlineInputBorder(),
        ),
      ),
    ],
  );
}

class _BiasCheckPanel extends StatefulWidget {
  const _BiasCheckPanel();

  @override
  State<_BiasCheckPanel> createState() => _BiasCheckPanelState();
}

class _BiasCheckPanelState extends State<_BiasCheckPanel> {
  final Set<int> _checked = {};

  @override
  Widget build(BuildContext context) {
    const questions = [
      '是不是因为已经投入了很多，所以不愿意放弃？',
      '是不是因为身边多数人这样做，所以觉得自己也应该这样？',
      '我是在选择长期价值，还是只想避免眼前的不舒服？',
      '我是否只寻找了支持当前判断的信息？',
    ];
    return Column(
      children: [
        for (var index = 0; index < questions.length; index++)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _checked.contains(index),
            title: Text(questions[index]),
            onChanged: (value) {
              setState(() {
                value == true ? _checked.add(index) : _checked.remove(index);
              });
            },
          ),
        Text(
          '勾选不代表你“犯了错误”，只表示这一项值得再想一次。',
          style: Theme.of(context).textTheme.labelMedium,
        ),
      ],
    );
  }
}

class _GameAnalysisPanel extends StatelessWidget {
  const _GameAnalysisPanel();

  @override
  Widget build(BuildContext context) => Column(
    children: [
      const _ThinkingPrompt(title: '我真正想得到什么？', hint: '目标不等于表面上的要求……'),
      const SizedBox(height: 12),
      const _ThinkingPrompt(
        title: '我的 BATNA（谈不成时的最佳替代方案）',
        hint: '如果不接受当前方案，我还能做什么？',
      ),
      const SizedBox(height: 12),
      const _ThinkingPrompt(title: '对方真正关注的利益', hint: '尝试站在对方位置理解需求……'),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: sparkOrange.withValues(alpha: .07),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('利益重叠空间', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 12),
            _OverlapBar(),
            SizedBox(height: 9),
            Text(
              '填写双方条件后，这里将展示可协商区间，并在方案低于你的底线时进行提醒。',
              style: TextStyle(fontSize: 12.5, height: 1.4),
            ),
          ],
        ),
      ),
    ],
  );
}

class _OverlapBar extends StatelessWidget {
  const _OverlapBar();

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(5),
    child: const SizedBox(
      height: 9,
      child: Row(
        children: [
          Expanded(flex: 3, child: ColoredBox(color: Color(0xFF8DBAD1))),
          Expanded(flex: 4, child: ColoredBox(color: Color(0xFF8FBEA5))),
          Expanded(flex: 3, child: ColoredBox(color: Color(0xFFDDB080))),
        ],
      ),
    ),
  );
}

class _FutureSimulatorPanel extends StatefulWidget {
  const _FutureSimulatorPanel();

  @override
  State<_FutureSimulatorPanel> createState() => _FutureSimulatorPanelState();
}

class _FutureSimulatorPanelState extends State<_FutureSimulatorPanel> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    const paths = [
      ('选择 A', '继续当前方向', '稳定积累，短期压力较低'),
      ('选择 B', '进入新的方向', '成长空间较高，前六个月波动更明显'),
      ('暂不决定', '保留现状三个月', '获得更多信息，但可能错过当前窗口'),
    ];
    return Column(
      children: [
        for (var index = 0; index < paths.length; index++)
          Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: InkWell(
              onTap: () => setState(() => _selected = index),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: _selected == index
                      ? sparkGreen.withValues(alpha: .08)
                      : Colors.transparent,
                  border: Border.all(
                    color: _selected == index
                        ? sparkGreen
                        : Theme.of(context).dividerColor,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      _selected == index
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      color: _selected == index ? sparkGreen : sparkMuted,
                      size: 19,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${paths[index].$1} · ${paths[index].$2}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            paths[index].$3,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        const SizedBox(height: 5),
        Text(
          '模拟的是基于现有记录的趋势，不是对命运或结果的预测。',
          style: Theme.of(context).textTheme.labelMedium,
        ),
      ],
    );
  }
}

class _ReflectionCard extends StatelessWidget {
  final List<DecisionReflection> reflections;
  final VoidCallback onAdd;

  const _ReflectionCard({required this.reflections, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    if (reflections.isEmpty) {
      return _EmptyThoughtCard(action: '写下第一条', onTap: onAdd);
    }
    return SparkCard(
      child: Column(
        children: [
          for (var index = 0; index < reflections.length; index++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(reflections[index].content),
                      const SizedBox(height: 5),
                      Text(
                        reflections[index].date,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (index != reflections.length - 1)
              Divider(height: 24, color: Theme.of(context).dividerColor),
          ],
        ],
      ),
    );
  }
}

class _FutureMessagesCard extends StatelessWidget {
  final List<FutureMessage> messages;
  final VoidCallback onAdd;

  const _FutureMessagesCard({required this.messages, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return _EmptyThoughtCard(action: '写一封信', onTap: onAdd);
    }
    return SparkCard(
      child: Column(
        children: [
          for (var index = 0; index < messages.length; index++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '将在${messages[index].delivery}送达',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '内容已封存',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (index != messages.length - 1)
              Divider(height: 24, color: Theme.of(context).dividerColor),
          ],
        ],
      ),
    );
  }
}

class _EmptyThoughtCard extends StatelessWidget {
  final String action;
  final VoidCallback onTap;

  const _EmptyThoughtCard({required this.action, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surface,
    borderRadius: BorderRadius.circular(12),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 48,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).dividerColor),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          action,
          style: const TextStyle(color: sparkBlue, fontWeight: FontWeight.w600),
        ),
      ),
    ),
  );
}
