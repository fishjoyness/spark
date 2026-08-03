import 'package:flutter/material.dart';

class AiChatPage extends StatelessWidget {
  const AiChatPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('\u590d\u76d8\u5bf9\u8bdd')),
    body: const Padding(
      padding: EdgeInsets.all(20),
      child: Align(
        alignment: Alignment.topLeft,
        child: Text(
          '\u4eca\u5929\u54ea\u4e00\u4e2a\u65f6\u523b\uff0c\u4f60\u6700\u60f3\u4e3a\u81ea\u5df1\u70b9\u4eae\u4e00\u6735\u5c0f\u706b\u82b1\uff1f',
        ),
      ),
    ),
  );
}
