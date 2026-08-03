import 'package:flutter/material.dart';

const sparkBlue = Color(0xFF4D9BC6);
const sparkGreen = Color(0xFF73A98D);
const sparkOrange = Color(0xFFD99A62);
const sparkPurple = Color(0xFF8E83B8);
const sparkRose = Color(0xFFC98787);
const sparkInk = Color(0xFF202629);
const sparkMuted = Color(0xFF7C858A);
const sparkBlueSoft = Color(0xFFEAF4F8);
const sparkGreenSoft = Color(0xFFEDF6F1);
const sparkOrangeSoft = Color(0xFFFAF1E8);
const sparkPurpleSoft = Color(0xFFF2EFF8);

Widget sparkTextContextMenu(
  BuildContext context,
  EditableTextState editableTextState,
) {
  void run(String label) {
    editableTextState.hideToolbar();
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(
        content: Text('$label功能将在对应服务接入后启用'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  return AdaptiveTextSelectionToolbar.buttonItems(
    anchors: editableTextState.contextMenuAnchors,
    buttonItems: [
      for (final label in const ['翻译', '浏览器搜索', '朗读', '问 DeepSeek'])
        ContextMenuButtonItem(label: label, onPressed: () => run(label)),
    ],
  );
}

class SparkSection extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? trailing;
  const SparkSection({
    super.key,
    required this.title,
    this.subtitle,
    required this.child,
    this.trailing,
  });
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          ?trailing,
        ],
      ),
      if (subtitle != null)
        Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(
            subtitle!,
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ),
      const SizedBox(height: 8),
      child,
    ],
  );
}

class SparkCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const SparkCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(13),
  });
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(padding: padding, child: child),
  );
}

class MetricChip extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const MetricChip({
    super.key,
    required this.value,
    required this.label,
    this.color = sparkBlue,
  });
  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium,
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}

class SparkTopTabs extends StatelessWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const SparkTopTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (var index = 0; index < labels.length; index++) ...[
        Expanded(
          child: Material(
            color: selectedIndex == index
                ? sparkBlueSoft
                : Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              onTap: () => onChanged(index),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: selectedIndex == index
                        ? sparkBlue.withValues(alpha: .14)
                        : Theme.of(context).dividerColor,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  labels[index],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selectedIndex == index ? sparkBlue : sparkMuted,
                    fontSize: 13,
                    fontWeight: selectedIndex == index
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (index != labels.length - 1) const SizedBox(width: 7),
      ],
    ],
  );
}
