import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext c) => Scaffold(
    appBar: AppBar(title: const Text('\u6211\u7684')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFECE8E8)),
          ),
          child: const Column(
            children: [
              Icon(
                Icons.local_fire_department_rounded,
                color: Color(0xFF56AEE0),
                size: 46,
              ),
              SizedBox(height: 8),
              Text(
                '86',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
              ),
              Text(
                '\u8fd9\u662f\u4f60\u79ef\u7d2f\u7684\u5c0f\u706b\u82b1',
                style: TextStyle(color: Color(0xFF918B8E)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const ListTile(
          leading: Icon(Icons.settings_outlined),
          title: Text('\u7cfb\u7edf\u8bbe\u7f6e'),
        ),
      ],
    ),
  );
}
