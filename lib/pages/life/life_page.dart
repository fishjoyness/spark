import 'package:flutter/material.dart';
import '../../widgets/common/spark_ui.dart';
import 'create_life_post_page.dart';

class LifePage extends StatefulWidget {
  const LifePage({super.key});
  @override
  State<LifePage> createState() => _LifePageState();
}

class _LifePageState extends State<LifePage> {
  String filter = '\u5168\u90e8';
  String query = '';
  bool showSearch = false;
  final tags = const [
    '\u5168\u90e8',
    '\u65e5\u5e38',
    '\u65c5\u884c',
    '\u97f3\u4e50',
    '\u6444\u5f71',
    '\u9605\u8bfb',
    '\u5012\u6570\u65e5',
  ];
  final posts = <_LifePostData>[
    _LifePostData(
      date: '2026.07.26  19:20',
      mood: '\u5e73\u9759',
      tag: '\u6444\u5f71',
      text:
          '\u5728\u6e56\u8fb9\u8d70\u4e86\u5f88\u4e45\u3002\u6ca1\u6709\u8ba1\u5212\uff0c\u4e5f\u6ca1\u6709\u8981\u5b8c\u6210\u7684\u4e8b\uff0c\u53ea\u662f\u770b\u7740\u5929\u8272\u6162\u6162\u53d8\u6697\u3002',
      kind: _PostKind.photo,
      futureMessages: [],
    ),
    _LifePostData(
      date: '2026.07.22  23:08',
      mood: '\u611f\u52a8',
      tag: '\u97f3\u4e50',
      text:
          '\u8fd9\u9996\u6b4c\u966a\u6211\u5b8c\u6210\u4e86\u4eca\u5929\u6700\u540e\u4e00\u6bb5\u4ee3\u7801\u3002',
      kind: _PostKind.music,
      futureMessages: [],
    ),
    _LifePostData(
      date: '2026.07.18  08:30',
      mood: '\u671f\u5f85',
      tag: '\u5012\u6570\u65e5',
      text:
          '\u8ddd\u79bb\u516d\u7ea7\u8003\u8bd5\u8fd8\u6709 24 \u5929\u3002\u7a33\u6b65\u63a8\u8fdb\u4e2d\u3002',
      kind: _PostKind.countdown,
      futureMessages: [],
    ),
  ];

  List<_LifePostData> get visiblePosts => posts.where((post) {
    final matchesTag = filter == '\u5168\u90e8' || post.tag == filter;
    final keyword = query.trim().toLowerCase();
    final matchesQuery =
        keyword.isEmpty ||
        post.text.toLowerCase().contains(keyword) ||
        post.tag.toLowerCase().contains(keyword) ||
        post.mood.toLowerCase().contains(keyword);
    return matchesTag && matchesQuery;
  }).toList();

  Future<void> _createPost() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (_) => const CreateLifePostPage()),
    );
    if (result == null || result['text']!.trim().isEmpty) return;
    setState(() {
      posts.insert(
        0,
        _LifePostData(
          date: '\u521a\u521a',
          mood: result['mood']!,
          tag: result['tag']!,
          text: result['text']!,
          kind: result['tag'] == '\u97f3\u4e50'
              ? _PostKind.music
              : _PostKind.text,
          futureMessages: [],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('\u751f\u6d3b'),
          Text(
            'Life',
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
          tooltip: '\u641c\u7d22\u751f\u6d3b\u8bb0\u5f55',
          onPressed: () => setState(() => showSearch = !showSearch),
          icon: const Icon(Icons.search_rounded),
        ),
        IconButton(
          tooltip: '\u8bb0\u5f55\u751f\u6d3b',
          onPressed: _createPost,
          icon: const Icon(
            Icons.add_circle_rounded,
            color: sparkBlue,
            size: 30,
          ),
        ),
        const SizedBox(width: 8),
      ],
    ),
    body: CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: SizedBox(
            height: 52,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              scrollDirection: Axis.horizontal,
              itemCount: tags.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) => ChoiceChip(
                showCheckmark: false,
                selectedColor: sparkBlueSoft,
                label: Text(tags[i]),
                selected: filter == tags[i],
                onSelected: (_) => setState(() => filter = tags[i]),
              ),
            ),
          ),
        ),
        if (showSearch)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 2, 14, 9),
              child: TextField(
                autofocus: true,
                onChanged: (value) => setState(() => query = value),
                decoration: const InputDecoration(
                  hintText:
                      '\u641c\u7d22\u6bd5\u4e1a\u3001\u665a\u971e\u3001\u97f3\u4e50\u2026',
                  prefixIcon: Icon(Icons.search_rounded, size: 20),
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
          ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(14, 2, 14, 12),
            child: _OnThisDayCard(),
          ),
        ),
        if (visiblePosts.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                '\u6ca1\u6709\u627e\u5230\u76f8\u5173\u7684\u751f\u6d3b\u8bb0\u5f55\u3002',
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 30),
            sliver: SliverList.separated(
              itemCount: visiblePosts.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (_, i) => _LifePostCard(
                post: visiblePosts[i],
                onAddFutureMessage: () => _addFutureMessage(visiblePosts[i]),
              ),
            ),
          ),
      ],
    ),
  );

  void _addFutureMessage(_LifePostData post) {
    final controller = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (sheetContext) => SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            10,
            18,
            MediaQuery.viewInsetsOf(sheetContext).bottom + 16,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  autofocus: true,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: '\u4fdd\u5b58',
                visualDensity: VisualDensity.compact,
                onPressed: () {
                  final value = controller.text.trim();
                  if (value.isNotEmpty) {
                    setState(() => post.futureMessages.add(value));
                  }
                  Navigator.pop(sheetContext);
                },
                icon: const Icon(
                  Icons.check_rounded,
                  size: 22,
                  color: sparkGreen,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnThisDayCard extends StatelessWidget {
  const _OnThisDayCard();
  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surface,
    borderRadius: BorderRadius.circular(11),
    child: InkWell(
      borderRadius: BorderRadius.circular(11),
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: const Color(0xFFF1E9DD),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.history_rounded,
                color: sparkOrange,
                size: 17,
              ),
            ),
            const SizedBox(width: 9),
            const Expanded(
              child: Text(
                '\u53bb\u5e74\u4eca\u65e5',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            const Icon(Icons.chevron_right, size: 19),
          ],
        ),
      ),
    ),
  );
}

class _LifePostCard extends StatefulWidget {
  final _LifePostData post;
  final VoidCallback onAddFutureMessage;
  const _LifePostCard({required this.post, required this.onAddFutureMessage});
  @override
  State<_LifePostCard> createState() => _LifePostCardState();
}

class _LifePostCardState extends State<_LifePostCard> {
  bool showMessages = false;
  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    return SparkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _PostTag(text: post.mood, color: sparkOrange),
              const SizedBox(width: 7),
              _PostTag(text: post.tag, color: sparkPurple),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 10),
          Text(post.text, style: const TextStyle(fontSize: 15, height: 1.32)),
          const SizedBox(height: 7),
          _PostAttachment(kind: post.kind),
          if (post.kind != _PostKind.text) const SizedBox(height: 8),
          Row(
            children: [
              Text(
                post.date,
                style: const TextStyle(fontSize: 11, color: sparkMuted),
              ),
              const Spacer(),
              IconButton(
                tooltip: '\u8bc4\u8bba',
                onPressed: widget.onAddFutureMessage,
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.mail_outline_rounded,
                  size: 19,
                  color: sparkBlue,
                ),
              ),
            ],
          ),
          if (post.futureMessages.isNotEmpty) ...[
            const Divider(),
            InkWell(
              onTap: () => setState(() => showMessages = !showMessages),
              child: Row(
                children: [
                  const Icon(
                    Icons.favorite_rounded,
                    size: 16,
                    color: Color(0xFFC98787),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${post.futureMessages.length}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  Icon(showMessages ? Icons.expand_less : Icons.expand_more),
                ],
              ),
            ),
            if (showMessages)
              for (final message in post.futureMessages)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F3F3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(message),
                ),
          ],
        ],
      ),
    );
  }
}

class _PostAttachment extends StatelessWidget {
  final _PostKind kind;
  const _PostAttachment({required this.kind});
  @override
  Widget build(BuildContext context) {
    switch (kind) {
      case _PostKind.photo:
        return Container(
          height: 180,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFBCD6E2), Color(0xFFE7E1D3)],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Icon(
              Icons.landscape_outlined,
              size: 58,
              color: Color(0xFF6F93A5),
            ),
          ),
        );
      case _PostKind.music:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7F7),
            borderRadius: BorderRadius.circular(9),
          ),
          child: const Row(
            children: [
              SizedBox(
                width: 34,
                height: 34,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(0xFFE6E6E6),
                    borderRadius: BorderRadius.all(Radius.circular(7)),
                  ),
                  child: Icon(
                    Icons.headphones_rounded,
                    size: 18,
                    color: sparkMuted,
                  ),
                ),
              ),
              SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Luv Letter',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'DJ Okawari',
                      style: TextStyle(fontSize: 11, color: sparkMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      case _PostKind.countdown:
        return Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFFF1E9DD),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Icon(Icons.hourglass_bottom_rounded, color: sparkOrange),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  '\u8ddd\u79bb\u516d\u7ea7\u8003\u8bd5',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                '24 \u5929',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: sparkOrange,
                ),
              ),
            ],
          ),
        );
      case _PostKind.text:
        return const SizedBox.shrink();
    }
  }
}

class _PostTag extends StatelessWidget {
  final String text;
  final Color color;
  const _PostTag({required this.text, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(7),
    ),
    child: Text(
      text,
      style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600),
    ),
  );
}

enum _PostKind { text, photo, music, countdown }

class _LifePostData {
  final String date;
  final String mood;
  final String tag;
  final String text;
  final _PostKind kind;
  final List<String> futureMessages;
  _LifePostData({
    required this.date,
    required this.mood,
    required this.tag,
    required this.text,
    required this.kind,
    required this.futureMessages,
  });
}
