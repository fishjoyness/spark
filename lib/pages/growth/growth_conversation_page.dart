import 'package:flutter/material.dart';
import '../../widgets/common/spark_ui.dart';

class GrowthConversationPage extends StatelessWidget {
  const GrowthConversationPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('\u6df1\u5ea6\u590d\u76d8')),
    body: Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: const [
              _Bubble(
                text:
                    '\u6211\u6ce8\u610f\u5230\uff0c\u4f60\u5728\u5904\u7406\u9700\u8981\u641c\u7d22\u8d44\u6599\u7684\u4efb\u52a1\u65f6\uff0c\u5bb9\u6613\u5728\u201c\u5199\u4ee3\u7801\u201d\u548c\u201c\u67e5\u8d44\u6599\u201d\u4e4b\u95f4\u9891\u7e41\u5207\u6362\u3002\u8fd9\u662f\u4e00\u4e2a\u771f\u5b9e\u7684\u6469\u64e6\u70b9\u3002',
                fromUser: false,
              ),
              SizedBox(height: 12),
              _Bubble(
                text:
                    '\u5bf9\uff0c\u6bcf\u6b21\u67e5\u5b8c\u9875\u9762\u518d\u56de\u4ee3\u7801\u6846\uff0c\u601d\u8def\u5c31\u65ad\u4e86\u3002',
                fromUser: true,
              ),
              SizedBox(height: 12),
              _Bubble(
                text:
                    '\u4e0b\u6b21\u53ef\u4ee5\u8bd5\u4e00\u4e2a\u5c0f\u65b9\u6cd5\uff1a\u628a\u5f85\u67e5\u95ee\u9898\u5148\u8bb0\u5165 TODO\uff0c\u6bcf\u5199\u6ee1 15 \u5206\u949f\u6216\u4e00\u4e2a\u903b\u8f91\u5757\u540e\uff0c\u518d\u7edf\u4e00\u641c\u7d22\u3002\u4f60\u613f\u610f\u660e\u5929\u8bd5\u4e00\u6b21\u5417\uff1f',
                fromUser: false,
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              decoration: InputDecoration(
                hintText: '\u8bf4\u8bf4\u4f60\u7684\u611f\u53d7\u2026',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                suffixIcon: const Icon(Icons.send_rounded, color: sparkBlue),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _Bubble extends StatelessWidget {
  final String text;
  final bool fromUser;
  const _Bubble({required this.text, required this.fromUser});
  @override
  Widget build(BuildContext context) => Align(
    alignment: fromUser ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      constraints: const BoxConstraints(maxWidth: 310),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: fromUser ? const Color(0xFFA79FA3) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: fromUser ? null : Border.all(color: const Color(0xFFE5E7E7)),
      ),
      child: Text(
        text,
        style: TextStyle(
          height: 1.55,
          color: fromUser ? Colors.white : sparkInk,
        ),
      ),
    ),
  );
}
