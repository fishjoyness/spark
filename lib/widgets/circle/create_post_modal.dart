import 'package:flutter/material.dart';

Future<void> showCreatePostModal(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      builder: (_) => const Padding(
        padding: EdgeInsets.all(24),
        child: Text('\u53d1\u5e03\u4e00\u6761\u65b0\u52a8\u6001'),
      ),
    );
