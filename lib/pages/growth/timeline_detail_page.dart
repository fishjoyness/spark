import 'package:flutter/material.dart';
import '../../widgets/common/spark_ui.dart';

class TimelineDetailPage extends StatelessWidget {
  final int index;
  const TimelineDetailPage({super.key, required this.index});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('\u4eba\u751f\u8282\u70b9')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          height: 210,
          decoration: BoxDecoration(
            color: const Color(0xFFDDECF3),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.photo_outlined, size: 52, color: sparkBlue),
              SizedBox(height: 10),
              Text(
                '\u70b9\u51fb\u4e0b\u65b9\u201c\uff0b\u201d\u6dfb\u52a0\u5f53\u5929\u7167\u7247',
                style: TextStyle(color: sparkMuted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: IconButton.filledTonal(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              builder: (_) => const SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: Icon(Icons.photo_library_outlined),
                      title: Text('\u4ece\u76f8\u518c\u9009\u62e9'),
                    ),
                    ListTile(
                      leading: Icon(Icons.camera_alt_outlined),
                      title: Text('\u62cd\u6444\u7167\u7247'),
                    ),
                    SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            icon: const Icon(Icons.add_photo_alternate_outlined),
          ),
        ),
        const Text(
          '2026\u5e747\u670828\u65e5',
          style: TextStyle(fontSize: 12, color: sparkMuted),
        ),
        const SizedBox(height: 6),
        const Text(
          'Spark \u4eca\u65e5\u9875\u5b8c\u6210\u91cd\u6784',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 20),
        const SparkSection(
          title: '\u5f53\u5929\u8bb0\u5f55',
          child: SparkCard(
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.task_alt_rounded, color: sparkGreen),
                  title: Text('\u4efb\u52a1\u89c4\u5212'),
                  subtitle: Text(
                    '\u5b8c\u6210 3 / 4 \u9879\u6838\u5fc3\u4efb\u52a1',
                  ),
                ),
                Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.timeline_rounded, color: sparkBlue),
                  title: Text('\u884c\u4e3a\u65e5\u5fd7'),
                  subtitle: Text(
                    '\u6df1\u5ea6\u5de5\u4f5c 4 \u5c0f\u65f6 20 \u5206\u949f',
                  ),
                ),
                Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.auto_awesome_mosaic_outlined,
                    color: sparkPurple,
                  ),
                  title: Text('Life'),
                  subtitle: Text(
                    '\u7559\u4e0b 1 \u6761\u751f\u6d3b\u8bb0\u5f55',
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const SparkSection(
          title: 'AI \u5f53\u65e5\u603b\u7ed3',
          child: SparkCard(
            child: Text(
              '\u4eca\u5929\u91cd\u8981\u7684\u4e0d\u53ea\u662f\u5b8c\u6210\u4e86\u4e00\u4e2a\u9875\u9762\uff0c\u800c\u662f\u4f60\u5f00\u59cb\u628a\u4e00\u4e2a\u60f3\u6cd5\u53d8\u6210\u53ef\u4ee5\u88ab\u771f\u5b9e\u4f7f\u7528\u7684\u4e1c\u897f\u3002',
            ),
          ),
        ),
        const SizedBox(height: 20),
        const SparkSection(
          title: '\u5199\u7ed9\u8fd9\u4e00\u5929',
          child: SparkCard(
            child: TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText:
                    '\u591a\u5e74\u540e\u56de\u6765\u65f6\uff0c\u4f60\u60f3\u5bf9\u5f53\u65f6\u7684\u81ea\u5df1\u8bf4\u4ec0\u4e48\uff1f',
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
