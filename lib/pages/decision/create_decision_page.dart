import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';
import 'decision_models.dart';

class CreateDecisionPage extends StatefulWidget {
  const CreateDecisionPage({super.key});

  @override
  State<CreateDecisionPage> createState() => _CreateDecisionPageState();
}

class _CreateDecisionPageState extends State<CreateDecisionPage> {
  final _titleController = TextEditingController();
  final _whyController = TextEditingController();
  final _noActionController = TextEditingController();
  final _initialThoughtController = TextEditingController();
  int _step = 0;
  String _horizon = '未来一年';

  @override
  void dispose() {
    _titleController.dispose();
    _whyController.dispose();
    _noActionController.dispose();
    _initialThoughtController.dispose();
    super.dispose();
  }

  bool get _canContinue => switch (_step) {
    0 => _titleController.text.trim().isNotEmpty,
    1 => _whyController.text.trim().isNotEmpty,
    _ => true,
  };

  void _next() {
    FocusScope.of(context).unfocus();
    if (!_canContinue) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('先写下这一页最重要的内容')));
      return;
    }
    if (_step < 2) {
      setState(() => _step++);
      return;
    }
    Navigator.pop(
      context,
      DecisionRecord(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        whyNow: _whyController.text.trim(),
        noAction: _noActionController.text.trim().isEmpty
            ? '尚未填写'
            : _noActionController.text.trim(),
        horizon: _horizon,
        status: DecisionStatus.cooling,
        createdAt: '今天',
        coolingRemaining: '24小时',
        reflections: _initialThoughtController.text.trim().isEmpty
            ? const []
            : [
                DecisionReflection(
                  content: _initialThoughtController.text.trim(),
                  date: '今天 · 初始想法',
                ),
              ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const titles = ['先看清问题', '理解它为何重要', '进入冷静期'];
    return Scaffold(
      appBar: AppBar(
        title: const Text('创建重大决策'),
        leading: IconButton(
          tooltip: '关闭',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '0${_step + 1}',
                        style: const TextStyle(
                          color: sparkBlue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '  /  03',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const Spacer(),
                      Text(
                        titles[_step],
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (_step + 1) / 3,
                      minHeight: 5,
                      color: sparkBlue,
                      backgroundColor: sparkBlue.withValues(alpha: .1),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: _step,
                children: [
                  _ProblemStep(
                    titleController: _titleController,
                    horizon: _horizon,
                    onHorizonChanged: (value) {
                      setState(() => _horizon = value);
                    },
                    onChanged: (_) => setState(() {}),
                  ),
                  _ContextStep(
                    whyController: _whyController,
                    noActionController: _noActionController,
                    onChanged: (_) => setState(() {}),
                  ),
                  _CoolingStep(
                    title: _titleController.text.trim(),
                    horizon: _horizon,
                    thoughtController: _initialThoughtController,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                border: Border(
                  top: BorderSide(color: Theme.of(context).dividerColor),
                ),
              ),
              child: Row(
                children: [
                  if (_step > 0)
                    TextButton(
                      onPressed: () => setState(() => _step--),
                      child: const Text('上一步'),
                    ),
                  if (_step > 0) const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton(
                      onPressed: _next,
                      child: Text(_step == 2 ? '建立决策并开始冷静期' : '继续'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProblemStep extends StatelessWidget {
  final TextEditingController titleController;
  final String horizon;
  final ValueChanged<String> onHorizonChanged;
  final ValueChanged<String> onChanged;

  const _ProblemStep({
    required this.titleController,
    required this.horizon,
    required this.onHorizonChanged,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
    children: [
      Text('我真正需要决定什么？', style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 8),
      Text(
        '先把问题写清楚。一个准确的问题，比急着寻找答案更重要。',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      const SizedBox(height: 24),
      TextField(
        controller: titleController,
        autofocus: true,
        onChanged: onChanged,
        minLines: 3,
        maxLines: 5,
        decoration: const InputDecoration(
          hintText: '例如：是否接受一份需要离开现在城市的工作？',
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 24),
      Text('它影响多远的未来？', style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 10),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final value in ['未来一年', '未来三年', '未来十年', '尚不确定'])
            ChoiceChip(
              label: Text(value),
              selected: horizon == value,
              onSelected: (_) => onHorizonChanged(value),
            ),
        ],
      ),
    ],
  );
}

class _ContextStep extends StatelessWidget {
  final TextEditingController whyController;
  final TextEditingController noActionController;
  final ValueChanged<String> onChanged;

  const _ContextStep({
    required this.whyController,
    required this.noActionController,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
    children: [
      Text('为什么必须现在决定？', style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 8),
      Text(
        '把现实中的时间限制、变化和真正压力写下来。',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      const SizedBox(height: 20),
      TextField(
        controller: whyController,
        onChanged: onChanged,
        minLines: 3,
        maxLines: 5,
        decoration: const InputDecoration(
          labelText: '现在做决定的原因',
          hintText: '例如：对方需要我在本周五之前答复',
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 20),
      TextField(
        controller: noActionController,
        minLines: 3,
        maxLines: 5,
        decoration: const InputDecoration(
          labelText: '如果暂时什么都不做，会怎样？',
          hintText: '不行动也是一种选择，写下它可能带来的结果',
          border: OutlineInputBorder(),
        ),
      ),
    ],
  );
}

class _CoolingStep extends StatelessWidget {
  final String title;
  final String horizon;
  final TextEditingController thoughtController;

  const _CoolingStep({
    required this.title,
    required this.horizon,
    required this.thoughtController,
  });

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
    children: [
      Text('给重要选择一点时间', style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 8),
      Text(
        '创建后将进入 24 小时冷静期。期间可以继续补充资料和想法，但不能立即确认执行。',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      const SizedBox(height: 22),
      SparkCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.hourglass_bottom_rounded, color: sparkOrange),
                SizedBox(width: 8),
                Text('24 小时冷静期', style: TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 14),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              horizon,
              style: const TextStyle(color: sparkBlue, fontSize: 12),
            ),
          ],
        ),
      ),
      const SizedBox(height: 22),
      TextField(
        controller: thoughtController,
        minLines: 4,
        maxLines: 7,
        decoration: const InputDecoration(
          labelText: '先留下一条初始想法（可选）',
          hintText: '此刻最直觉的判断是什么？不用急着证明它。',
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: sparkGreen.withValues(alpha: .08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.lock_outline_rounded, color: sparkGreen, size: 19),
            SizedBox(width: 9),
            Expanded(
              child: Text(
                '你的思考默认只属于自己。Spark 不会替你选择，也不会把任何结果评价为正确或错误。',
                style: TextStyle(fontSize: 12.5, height: 1.45),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
