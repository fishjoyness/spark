import 'package:flutter/material.dart';
import '../../core/account_store.dart';
import '../../core/app_settings.dart';
import '../../widgets/common/spark_ui.dart';
import 'edit_profile_page.dart';
import 'my_subpages.dart';
import 'system_settings_page.dart';

class MyPage extends StatefulWidget {
  final bool assetsEnabled;
  final bool decisionEnabled;
  final void Function(bool assets, bool decision) onModulesChanged;
  const MyPage({
    super.key,
    required this.assetsEnabled,
    required this.decisionEnabled,
    required this.onModulesChanged,
  });
  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  late bool assets = widget.assetsEnabled;
  late bool decision = widget.decisionEnabled;

  @override
  void didUpdateWidget(covariant MyPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    assets = widget.assetsEnabled;
    decision = widget.decisionEnabled;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('\u6211\u7684'),
          Text(
            'My',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: sparkMuted,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: '\u7cfb\u7edf\u8bbe\u7f6e',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SystemSettingsPage()),
          ),
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 30),
      children: [
        _GrowthIdentityCard(
          onEdit: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const EditProfilePage()),
            );
            if (mounted) setState(() {});
          },
          onSparkTap: () => _showSparkDialog(context),
        ),
        const SizedBox(height: 14),
        const SparkSection(
          title: '\u6210\u957f\u6982\u89c8',
          child: SparkCard(
            child: Column(
              children: [
                Row(
                  children: [
                    MetricChip(
                      value: '286',
                      label: '\u7d2f\u8ba1\u6210\u957f\u5929\u6570',
                    ),
                    MetricChip(
                      value: '94',
                      label: '\u5b8c\u6210\u76ee\u6807',
                      color: sparkGreen,
                    ),
                    MetricChip(
                      value: '412h',
                      label: '\u5fc3\u6d41\u65f6\u957f',
                      color: sparkPurple,
                    ),
                  ],
                ),
                SizedBox(height: 9),
                Divider(),
                SizedBox(height: 9),
                Row(
                  children: [
                    MetricChip(
                      value: '638',
                      label: 'Life \u8bb0\u5f55',
                      color: sparkOrange,
                    ),
                    MetricChip(
                      value: '12',
                      label: '\u6210\u957f\u8d44\u4ea7',
                      color: sparkBlue,
                    ),
                    MetricChip(
                      value: '7',
                      label: '\u4eba\u751f\u8282\u70b9',
                      color: sparkPurple,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        SparkSection(
          title: '\u6a21\u5757\u7ba1\u7406',
          child: SparkCard(
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  visualDensity: const VisualDensity(vertical: -3),
                  title: const Text('\u8d44\u4ea7 Assets'),
                  value: assets,
                  onChanged: (value) {
                    setState(() => assets = value);
                    widget.onModulesChanged(value, decision);
                  },
                ),
                const Divider(),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  visualDensity: const VisualDensity(vertical: -3),
                  title: const Text('\u51b3\u7b56 Decision'),
                  value: decision,
                  onChanged: (value) {
                    setState(() => decision = value);
                    widget.onModulesChanged(assets, value);
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        SparkSection(
          title: '\u6570\u636e\u4e0e\u8d26\u53f7',
          child: SparkCard(
            child: Column(
              children: [
                _SettingsRow(
                  title: '\u8d26\u53f7\u4e0e\u767b\u5f55',
                  value: AccountStore.current?.nickname ?? '\u672a\u767b\u5f55',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AccountAndLoginPage(),
                    ),
                  ),
                ),
                const Divider(),
                _SettingsRow(
                  title: '\u767b\u5f55\u8bbe\u5907',
                  value: '2 \u53f0',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginDevicesPage()),
                  ),
                ),
                const Divider(),
                AnimatedBuilder(
                  animation: AppSettings.instance,
                  builder: (_, _) => SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: const Text('\u4e91\u7aef\u540c\u6b65'),
                    value: AppSettings.instance.cloudSync,
                    onChanged: AppSettings.instance.setCloudSync,
                  ),
                ),
                const Divider(),
                _SettingsRow(
                  title: '\u672c\u5730\u5907\u4efd\u4e0e\u6062\u590d',
                  onTap: () => _showActionMessage(
                    context,
                    '\u5907\u4efd\u5165\u53e3\u5df2\u51c6\u5907\uff0c\u5c06\u5728\u672c\u5730\u6570\u636e\u5c42\u63a5\u5165\u540e\u542f\u7528\u3002',
                  ),
                ),
                const Divider(),
                _SettingsRow(
                  title: '\u5bfc\u51fa\u6210\u957f\u6863\u6848',
                  value: 'PDF / CSV',
                  onTap: () => _showActionMessage(
                    context,
                    '\u6210\u957f\u6863\u6848\u5bfc\u51fa\u5c06\u5728\u6570\u636e\u5e93\u63a5\u5165\u540e\u751f\u6210\u3002',
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        SparkSection(
          title: '\u8bbe\u7f6e\u4e0e\u652f\u6301',
          child: SparkCard(
            child: Column(
              children: [
                _SettingsRow(
                  title: '\u7cfb\u7edf\u8bbe\u7f6e',
                  value:
                      '\u4e3b\u9898\u3001\u5b57\u4f53\u3001\u901a\u77e5\u3001\u9690\u79c1',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SystemSettingsPage(),
                    ),
                  ),
                ),
                const Divider(),
                _SettingsRow(
                  title: '\u5e2e\u52a9\u4e2d\u5fc3',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const HelpCenterPage()),
                  ),
                ),
                const Divider(),
                _SettingsRow(
                  title: '\u5173\u4e8e Spark',
                  value: 'v1.0.0',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutSparkPage()),
                  ),
                ),
                const Divider(),
                _SettingsRow(
                  title: '\u53cd\u9988\u4e0e\u5efa\u8bae',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FeedbackPage()),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Center(
          child: Text(
            "Don't lose your Spark.",
            style: TextStyle(fontSize: 11, color: sparkMuted),
          ),
        ),
      ],
    ),
  );

  void _showActionMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _GrowthIdentityCard extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onSparkTap;
  const _GrowthIdentityCard({required this.onEdit, required this.onSparkTap});

  @override
  Widget build(BuildContext context) {
    final nickname = AccountStore.current?.nickname ?? '\u6211\u7684 Spark';
    return SparkCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: sparkBlueSoft,
            child: Text(
              nickname.characters.first,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: sparkBlue,
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nickname,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  AccountStore.current?.phone ??
                      '\u7f16\u8f91\u4e2a\u4eba\u8d44\u6599',
                  style: const TextStyle(fontSize: 11, color: sparkMuted),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onSparkTap,
            borderRadius: BorderRadius.circular(10),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Column(
                children: [
                  Icon(
                    Icons.local_fire_department_rounded,
                    color: sparkOrange,
                    size: 23,
                  ),
                  Text(
                    '24 \u5468',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: sparkOrange,
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: '\u7f16\u8f91\u4e2a\u4eba\u8d44\u6599',
            onPressed: onEdit,
            icon: const Icon(Icons.chevron_right_rounded, size: 20),
          ),
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final String title;
  final String? value;
  final VoidCallback? onTap;
  const _SettingsRow({required this.title, this.value, this.onTap});
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    dense: true,
    visualDensity: const VisualDensity(vertical: -2),
    title: Text(title),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (value != null)
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 150),
            child: Text(
              value!,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, color: sparkMuted),
            ),
          ),
        const SizedBox(width: 4),
        const Icon(Icons.chevron_right, size: 19),
      ],
    ),
    onTap: onTap,
  );
}

void _showSparkDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (_) => Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: const Padding(
        padding: EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_fire_department_rounded,
              color: Color(0xFFD57C59),
              size: 64,
            ),
            SizedBox(height: 8),
            Text(
              '24',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.w600),
            ),
            Text(
              '\u6709\u6548\u6210\u957f\u5468 \u00b7 \u6a59',
              style: TextStyle(
                color: Color(0xFFD57C59),
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 18),
            SparkCard(
              child: Column(
                children: [
                  _StageRow(
                    color: sparkBlue,
                    range: '0 - 9 \u5468',
                    name: '\u84dd',
                  ),
                  _StageRow(
                    color: sparkGreen,
                    range: '10 - 19 \u5468',
                    name: '\u7eff',
                  ),
                  _StageRow(
                    color: Color(0xFFD57C59),
                    range: '20 - 39 \u5468',
                    name: '\u6a59',
                  ),
                  _StageRow(
                    color: Color(0xFFE0B84F),
                    range: '40 - 49 \u5468',
                    name: '\u91d1',
                  ),
                  _StageRow(
                    color: sparkPurple,
                    range: '50+ \u5468',
                    name: '\u7d2b',
                  ),
                ],
              ),
            ),
            SizedBox(height: 14),
            Text(
              '\u6bcf\u5468\u5b8c\u6210 6 \u5929\u6210\u957f\u8ba1\u5212',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: sparkMuted, height: 1.5),
            ),
          ],
        ),
      ),
    ),
  );
}

class _StageRow extends StatelessWidget {
  final Color color;
  final String range;
  final String name;
  const _StageRow({
    required this.color,
    required this.range,
    required this.name,
  });
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Icon(Icons.local_fire_department_rounded, color: color, size: 17),
        const SizedBox(width: 7),
        Expanded(child: Text(range, style: const TextStyle(fontSize: 11))),
        Text(
          name,
          style: TextStyle(
            fontSize: 11,
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
