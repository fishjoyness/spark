import 'package:flutter/material.dart';

import '../../core/app_settings.dart';
import '../../widgets/common/spark_ui.dart';
import 'privacy_permissions_page.dart';

class SystemSettingsPage extends StatelessWidget {
  const SystemSettingsPage({super.key});

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: AppSettings.instance,
    builder: (context, _) {
      final settings = AppSettings.instance;
      return Scaffold(
        appBar: AppBar(title: const Text('\u7cfb\u7edf\u8bbe\u7f6e')),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 28),
          children: [
            const _SectionTitle('\u5916\u89c2\u4e0e\u9605\u8bfb'),
            SparkCard(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '\u4e3b\u9898\u6a21\u5f0f',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text('\u8ddf\u968f\u7cfb\u7edf'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text('\u6d45\u8272'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text('\u6df1\u8272'),
                        ),
                      ],
                      selected: {settings.themeMode},
                      showSelectedIcon: false,
                      style: const ButtonStyle(
                        visualDensity: VisualDensity(vertical: -3),
                        textStyle: WidgetStatePropertyAll(
                          TextStyle(fontSize: 12.5),
                        ),
                      ),
                      onSelectionChanged: (value) =>
                          settings.setThemeMode(value.first),
                    ),
                  ),
                  const Divider(height: 18),
                  Row(
                    children: [
                      const Text(
                        '\u5b57\u4f53\u5927\u5c0f',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      Text(
                        settings.fontScale < .95
                            ? '\u8f83\u5c0f'
                            : settings.fontScale > 1.08
                            ? '\u8f83\u5927'
                            : '\u6807\u51c6',
                        style: const TextStyle(color: sparkBlue),
                      ),
                    ],
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 3,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 7,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 12,
                      ),
                    ),
                    child: Slider(
                      value: settings.fontScale,
                      min: .85,
                      max: 1.25,
                      divisions: 4,
                      onChanged: settings.setFontScale,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const _SectionTitle('\u63d0\u9192\u4e0e AI'),
            SparkCard(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              child: Column(
                children: [
                  _ReminderRow(settings: settings),
                  const Divider(height: 1),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    visualDensity: const VisualDensity(vertical: -3),
                    title: const Text('AI \u5efa\u8bae'),
                    value: settings.aiSuggestions,
                    onChanged: settings.setAiSuggestions,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const _SectionTitle('\u6570\u636e\u4e0e\u9690\u79c1'),
            SparkCard(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              child: Column(
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    visualDensity: const VisualDensity(vertical: -3),
                    title: const Text('\u591a\u8bbe\u5907\u4e91\u540c\u6b65'),
                    value: settings.cloudSync,
                    onChanged: settings.setCloudSync,
                  ),
                  const Divider(height: 1),
                  _SettingsLink(
                    title: '\u9690\u79c1\u6743\u9650',
                    value: '\u76f8\u518c\u3001\u76f8\u673a\u3001\u901a\u77e5',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PrivacyPermissionsPage(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const _SectionTitle('\u5173\u4e8e Spark'),
            SparkCard(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              child: Column(
                children: [
                  const _SettingsLink(
                    title: '\u5f53\u524d\u7248\u672c',
                    value: '1.0.0',
                  ),
                  const Divider(height: 1),
                  const _SettingsLink(title: '\u5f00\u6e90\u8bb8\u53ef'),
                  const Divider(height: 1),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    visualDensity: const VisualDensity(vertical: -3),
                    title: const Text(
                      '\u5220\u9664\u8d26\u53f7\u4e0e\u6240\u6709\u6570\u636e',
                      style: TextStyle(color: Color(0xFFC65F5F)),
                    ),
                    trailing: const Icon(Icons.chevron_right, size: 19),
                    onTap: () => showDialog<void>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('\u786e\u8ba4\u5220\u9664\uff1f'),
                        content: const Text(
                          '\u771f\u6b63\u7684\u5220\u9664\u6d41\u7a0b\u5c06\u5728\u8d26\u53f7\u540e\u7aef\u63a5\u5165\u540e\u542f\u7528\u3002',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('\u53d6\u6d88'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _ReminderRow extends StatelessWidget {
  final AppSettings settings;

  const _ReminderRow({required this.settings});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: Row(
      children: [
        const Expanded(
          child: Text(
            '\u901a\u77e5\u63d0\u9192',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        TextButton(
          onPressed: () async {
            final value = await showTimePicker(
              context: context,
              initialTime: settings.reminderTime,
            );
            if (value != null) settings.setReminderTime(value);
          },
          child: Text(settings.reminderTime.format(context)),
        ),
        Switch(
          value: settings.notifications,
          onChanged: settings.setNotifications,
        ),
      ],
    ),
  );
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 2, bottom: 7),
    child: Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );
}

class _SettingsLink extends StatelessWidget {
  final String title;
  final String? value;
  final VoidCallback? onTap;

  const _SettingsLink({required this.title, this.value, this.onTap});

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    dense: true,
    visualDensity: const VisualDensity(vertical: -3),
    title: Text(title),
    onTap: onTap,
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (value != null)
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 140),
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
  );
}
