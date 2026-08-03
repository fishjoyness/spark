import 'package:flutter/material.dart';
import '../../widgets/common/spark_ui.dart';

class CreateLifePostPage extends StatefulWidget {
  const CreateLifePostPage({super.key});
  @override
  State<CreateLifePostPage> createState() => _CreateLifePostPageState();
}

class _CreateLifePostPageState extends State<CreateLifePostPage> {
  String mood = '\u5e73\u9759';
  String tag = '\u65e5\u5e38';
  final text = TextEditingController();
  final moods = const [
    '\u5f00\u5fc3',
    '\u5e73\u9759',
    '\u671f\u5f85',
    '\u7126\u8651',
    '\u9057\u61be',
    '\u611f\u52a8',
    '\u81ea\u5b9a\u4e49',
  ];
  final tags = <String>[
    '\u65e5\u5e38',
    '\u65c5\u884c',
    '\u5065\u8eab',
    '\u97f3\u4e50',
    '\u7f8e\u98df',
    '\u5b66\u4e60',
    '\u6444\u5f71',
    '\u9605\u8bfb',
  ];
  final attachments = <String>[];

  @override
  void dispose() {
    text.dispose();
    super.dispose();
  }

  void publish() {
    if (text.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            '\u5148\u5199\u4e0b\u8fd9\u4e00\u523b\u60f3\u7559\u4f4f\u7684\u5185\u5bb9\u3002',
          ),
        ),
      );
      return;
    }
    Navigator.pop(context, {
      'mood': mood,
      'tag': tag,
      'text': text.text.trim(),
      'attachments': attachments.join('\n'),
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.close_rounded),
      ),
      title: const Text('\u8bb0\u5f55\u751f\u6d3b'),
      actions: [
        TextButton(
          onPressed: publish,
          child: const Text(
            '\u4fdd\u5b58',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(width: 8),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 26),
      children: [
        const Text(
          '\u6b64\u523b\u7684\u5fc3\u60c5\u662f\u4ec0\u4e48\uff1f',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 7),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: moods
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      showCheckmark: false,
                      selectedColor: sparkBlueSoft,
                      visualDensity: const VisualDensity(vertical: -4),
                      labelPadding: const EdgeInsets.symmetric(horizontal: 7),
                      label: Text(item),
                      selected: mood == item,
                      onSelected: (_) => setState(() => mood = item),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Expanded(
              child: Text(
                '\u8fd9\u6761\u8bb0\u5f55\u5c5e\u4e8e\u54ea\u4e2a\u4e3b\u9898\uff1f',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
            TextButton.icon(
              onPressed: _addTag,
              icon: const Icon(Icons.add, size: 17),
              label: const Text('\u81ea\u5b9a\u4e49'),
            ),
          ],
        ),
        const SizedBox(height: 7),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final item in tags)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    showCheckmark: false,
                    selectedColor: sparkBlueSoft,
                    visualDensity: const VisualDensity(vertical: -4),
                    labelPadding: const EdgeInsets.symmetric(horizontal: 7),
                    label: Text(item),
                    selected: tag == item,
                    onSelected: (_) => setState(() => tag = item),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          '\u8bb0\u5f55',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 7),
        SparkCard(
          child: TextField(
            controller: text,
            autofocus: false,
            minLines: 6,
            maxLines: 10,
            style: const TextStyle(height: 1.35),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          '\u6dfb\u52a0\u5185\u5bb9',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          children: [
            _AttachButton(
              icon: Icons.image_outlined,
              label: '\u56fe\u7247',
              onTap: () => _addAttachment('\u56fe\u7247'),
            ),
            _AttachButton(
              icon: Icons.videocam_outlined,
              label: '\u89c6\u9891',
              onTap: () => _addAttachment('\u89c6\u9891'),
            ),
            _AttachButton(
              icon: Icons.link_rounded,
              label: '\u5916\u90e8\u94fe\u63a5',
              onTap: () => _addLink(),
            ),
            _AttachButton(
              icon: Icons.music_note_outlined,
              label: '\u97f3\u4e50',
              onTap: () => _addLink(),
            ),
          ],
        ),
        if (attachments.isNotEmpty) ...[
          const SizedBox(height: 16),
          for (final item in attachments)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.attachment_rounded, color: sparkBlue),
              title: Text(item),
              trailing: IconButton(
                onPressed: () => setState(() => attachments.remove(item)),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
        ],
      ],
    ),
  );

  void _addTag() {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('\u65b0\u5efa\u4e3b\u9898'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText:
                '\u4f8b\uff1a\u5c0f\u706b\u82b1\u3001\u521b\u4f5c\u3001\u5bb6\u4eba',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('\u53d6\u6d88'),
          ),
          FilledButton(
            onPressed: () {
              final value = controller.text.trim();
              if (value.isNotEmpty) {
                setState(() {
                  tags.add(value);
                  tag = value;
                });
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('\u6dfb\u52a0'),
          ),
        ],
      ),
    );
  }

  void _addAttachment(String kind) {
    setState(
      () => attachments.add(
        '$kind \u00b7 \u5f85\u63a5\u5165\u672c\u5730\u6587\u4ef6',
      ),
    );
  }

  void _addLink() {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('\u7c98\u8d34\u5916\u90e8\u94fe\u63a5'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'https://'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('\u53d6\u6d88'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() => attachments.add(controller.text.trim()));
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('\u751f\u6210\u5361\u7247'),
          ),
        ],
      ),
    );
  }
}

class _AttachButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _AttachButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7E7)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: sparkBlue),
          const SizedBox(height: 7),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 10),
          ),
        ],
      ),
    ),
  );
}
