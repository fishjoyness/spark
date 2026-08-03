import 'package:flutter/material.dart';

class TimelineCard extends StatelessWidget {
  final String time;
  final String title;
  const TimelineCard({super.key, required this.time, required this.title});
  @override
  Widget build(BuildContext context) =>
      ListTile(title: Text(title), leading: Text(time));
}
