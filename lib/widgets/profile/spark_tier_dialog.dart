import 'package:flutter/material.dart';

Future<void> showSparkTierDialog(BuildContext context) => showDialog<void>(
  context: context,
  builder: (_) => const AlertDialog(
    title: Text('\u5c0f\u706b\u82b1\u8fdb\u9636'),
    content: Text(
      '\u6bcf\u4e00\u6b21\u575a\u6301\uff0c\u90fd\u5728\u70b9\u4eae\u81ea\u5df1\u3002',
    ),
  ),
);
