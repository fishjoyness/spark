import 'package:flutter/material.dart';

Future<void> showEmergencyRescueModal(
  BuildContext context,
) => showModalBottomSheet<void>(
  context: context,
  builder: (_) => const Padding(
    padding: EdgeInsets.all(24),
    child: Text(
      '\u4f4e\u8017\u80fd\u6062\u590d\u534f\u8bae\uff1a\u559d\u53e3\u6c34\uff0c\u79bb\u5f00\u5c4f\u5e55\uff0c\u4f11\u606f\u4e94\u5206\u949f\u3002',
    ),
  ),
);
