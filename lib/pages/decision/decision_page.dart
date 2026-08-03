import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';
import 'create_decision_page.dart';
import 'decision_detail_page.dart';
import 'decision_models.dart';

class DecisionPage extends StatefulWidget {
  const DecisionPage({super.key});

  @override
  State<DecisionPage> createState() => _DecisionPageState();
}

class _DecisionPageState extends State<DecisionPage> {
  int _section = 0;

  final List<DecisionRecord> _records = [
    const DecisionRecord(
      id: 'new-city-job',
      title: '是否接受一份需要离开现在城市的工作？',
      whyNow: '对方希望我在本周五之前答复，当前岗位的项目也进入了新的阶段。',
      noAction: '继续留在现在的城市和团队，短期更稳定，但会放弃这次岗位窗口。',
      horizon: '未来三年',
      status: DecisionStatus.cooling,
      createdAt: '今天 09:20',
      coolingRemaining: '18小时',
      reflections: [
        DecisionReflection(
          content: '和朋友谈过之后，发现我担心的不只是搬家，而是离开已经熟悉的生活支持系统。',
          date: '今天 · 13:40',
        ),
      ],
    ),
    const DecisionRecord(
      id: 'spark-long-term',
      title: '是否把 Spark 作为未来三年的长期项目？',
      whyNow: '第一版产品结构已经成形，需要决定是否持续投入开发与研究。',
      noAction: '保持为个人实验项目，不设明确的长期投入。',
      horizon: '未来三年',
      status: DecisionStatus.thinking,
      createdAt: '7月24日',
      coolingRemaining: '',
      reflections: [
        DecisionReflection(
          content: '我真正想做的不是另一个待办软件，而是一套能够长期理解自己的成长系统。',
          date: '7月26日 · 产品复盘后',
        ),
      ],
      futureMessages: [
        FutureMessage(content: '如果未来觉得困难，希望你还记得最初为什么想做这件事。', delivery: '一年后'),
      ],
    ),
    const DecisionRecord(
      id: 'flutter',
      title: '是否系统学习 Flutter 并完成独立应用？',
      whyNow: '希望将产品想法真正做成可以运行的应用。',
      noAction: '继续停留在原型阶段，无法验证真实交互。',
      horizon: '未来一年',
      status: DecisionStatus.review,
      createdAt: '2025年7月',
      finalChoice: '投入一年系统学习 Flutter，并完成 Spark 第一版。',
      outcome: '已经完成开发环境搭建和核心页面第一轮实现。',
    ),
    const DecisionRecord(
      id: 'competition',
      title: '是否接受竞赛团队的额外项目？',
      whyNow: '团队邀请加入，但当时已有两个重要项目。',
      noAction: '保留精力完成已有目标。',
      horizon: '未来一年',
      status: DecisionStatus.decided,
      createdAt: '2026年3月',
      finalChoice: '拒绝额外项目，保护当前核心目标。',
      outcome: '原有项目如期推进，睡眠和专注节奏没有被打乱。',
    ),
    const DecisionRecord(
      id: 'course',
      title: '是否暂停一门收益已经很低的课程？',
      whyNow: '课程占用了大量时间，但与当前目标的关联逐渐减弱。',
      noAction: '继续投入剩余六周完成课程。',
      horizon: '未来一年',
      status: DecisionStatus.decided,
      createdAt: '2026年1月',
      finalChoice: '完成当前单元后停止，把时间转向项目实践。',
      outcome: '每周释放约四小时，用于稳定推进个人项目。',
    ),
  ];

  Future<void> _createDecision() async {
    final result = await Navigator.push<DecisionRecord>(
      context,
      MaterialPageRoute(builder: (_) => const CreateDecisionPage()),
    );
    if (result == null || !mounted) return;
    setState(() => _records.insert(0, result));
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('决策已建立，24 小时冷静期已经开始')));
  }

  void _updateRecord(DecisionRecord updated) {
    final index = _records.indexWhere((item) => item.id == updated.id);
    if (index == -1) return;
    setState(() => _records[index] = updated);
  }

  void _openDecision(DecisionRecord record) {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DecisionDetailPage(record: record, onChanged: _updateRecord),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const tabs = ['思考中', '已决定', '待回望'];
    final active = _records
        .where(
          (record) =>
              record.status == DecisionStatus.cooling ||
              record.status == DecisionStatus.thinking,
        )
        .toList();
    final decided = _records
        .where((record) => record.status == DecisionStatus.decided)
        .toList();
    final review = _records
        .where((record) => record.status == DecisionStatus.review)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Decision'),
        actions: [
          IconButton(
            tooltip: '创建重大决策',
            onPressed: _createDecision,
            icon: const Icon(Icons.add_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        key: const PageStorageKey('decision-page'),
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 30),
        children: [
          SparkTopTabs(
            labels: tabs,
            selectedIndex: _section,
            onChanged: (value) => setState(() => _section = value),
          ),
          const SizedBox(height: 12),
          if (_section == 0)
            for (var index = 0; index < active.length; index++) ...[
              _ActiveDecisionCard(
                record: active[index],
                onTap: () => _openDecision(active[index]),
              ),
              if (index != active.length - 1) const SizedBox(height: 8),
            ]
          else if (_section == 1)
            for (var index = 0; index < decided.length; index++) ...[
              _ArchiveDecisionCard(
                record: decided[index],
                onTap: () => _openDecision(decided[index]),
              ),
              if (index != decided.length - 1) const SizedBox(height: 8),
            ]
          else if (review.isEmpty)
            const SparkCard(child: Center(child: Text('暂无待回望记录')))
          else
            for (var index = 0; index < review.length; index++) ...[
              _ArchiveDecisionCard(
                record: review[index],
                onTap: () => _openDecision(review[index]),
              ),
              if (index != review.length - 1) const SizedBox(height: 8),
            ],
        ],
      ),
    );
  }
}

class _ActiveDecisionCard extends StatelessWidget {
  final DecisionRecord record;
  final VoidCallback onTap;

  const _ActiveDecisionCard({required this.record, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final status = record.status;
    final isCooling = status == DecisionStatus.cooling;
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(
              color: isCooling
                  ? sparkOrange.withValues(alpha: .35)
                  : Theme.of(context).dividerColor,
            ),
            borderRadius: BorderRadius.circular(15),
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
                    isCooling
                        ? '剩余 ${record.coolingRemaining}'
                        : record.createdAt,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(width: 2),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: sparkMuted,
                    size: 20,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                record.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 7),
              Text(
                '影响 ${record.horizon}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (isCooling) ...[
                const SizedBox(height: 13),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: .25,
                    minHeight: 5,
                    color: sparkOrange,
                    backgroundColor: sparkOrange.withValues(alpha: .12),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ArchiveDecisionCard extends StatelessWidget {
  final DecisionRecord record;
  final VoidCallback onTap;

  const _ArchiveDecisionCard({required this.record, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final status = record.status;
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).dividerColor),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          status.label,
                          style: TextStyle(
                            color: status.color,
                            fontSize: 11,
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
                    const SizedBox(height: 6),
                    Text(
                      record.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    if (record.finalChoice != null) ...[
                      const SizedBox(height: 5),
                      Text(
                        record.finalChoice!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 3),
              const Icon(
                Icons.chevron_right_rounded,
                color: sparkMuted,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
