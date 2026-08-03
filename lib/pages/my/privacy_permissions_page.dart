import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';

class PrivacyPermissionsPage extends StatefulWidget {
  const PrivacyPermissionsPage({super.key});

  @override
  State<PrivacyPermissionsPage> createState() => _PrivacyPermissionsPageState();
}

class _PrivacyPermissionsPageState extends State<PrivacyPermissionsPage> {
  bool photos = true;
  bool camera = false;
  bool notifications = true;
  bool aiAnalysis = true;
  bool lifeAnalysis = false;
  bool personalizedInsights = true;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      centerTitle: true,
      title: const Text('\u9690\u79c1\u6743\u9650'),
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
      children: [
        SparkCard(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          child: Column(
            children: [
              _PermissionRow(
                label: '\u76f8\u518c',
                value: photos,
                onChanged: (value) => setState(() => photos = value),
              ),
              const Divider(height: 1),
              _PermissionRow(
                label: '\u76f8\u673a',
                value: camera,
                onChanged: (value) => setState(() => camera = value),
              ),
              const Divider(height: 1),
              _PermissionRow(
                label: '\u901a\u77e5',
                value: notifications,
                onChanged: (value) => setState(() => notifications = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SparkCard(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          child: Column(
            children: [
              _PermissionRow(
                label: '成长数据用于 AI 分析',
                value: aiAnalysis,
                onChanged: (value) => setState(() => aiAnalysis = value),
              ),
              const Divider(height: 1),
              _PermissionRow(
                label: 'Life 内容参与洞察',
                value: lifeAnalysis,
                onChanged: (value) => setState(() => lifeAnalysis = value),
              ),
              const Divider(height: 1),
              _PermissionRow(
                label: '个性化成长洞察',
                value: personalizedInsights,
                onChanged: (value) =>
                    setState(() => personalizedInsights = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const SparkCard(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          child: Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                visualDensity: VisualDensity(vertical: -3),
                title: Text('个人信息收集清单'),
                trailing: Icon(Icons.chevron_right_rounded, size: 18),
              ),
              Divider(height: 1),
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                visualDensity: VisualDensity(vertical: -3),
                title: Text('第三方信息共享清单'),
                trailing: Icon(Icons.chevron_right_rounded, size: 18),
              ),
              Divider(height: 1),
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                visualDensity: VisualDensity(vertical: -3),
                title: Text('清除 AI 成长记忆'),
                trailing: Icon(Icons.chevron_right_rounded, size: 18),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _PermissionRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _PermissionRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => SwitchListTile(
    contentPadding: EdgeInsets.zero,
    dense: true,
    visualDensity: const VisualDensity(vertical: -3),
    title: Text(label),
    value: value,
    onChanged: onChanged,
  );
}
