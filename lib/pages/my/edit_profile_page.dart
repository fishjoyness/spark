import 'package:flutter/material.dart';

import '../../core/account_profile.dart';
import '../../core/account_store.dart';
import '../../widgets/common/spark_ui.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late String nickname;
  late String signature;
  late String gender;
  late String birthday;

  AccountProfile get account =>
      AccountStore.current ??
      const AccountProfile(phone: '19355397677', nickname: 'Spark 用户');

  @override
  void initState() {
    super.initState();
    nickname = account.nickname;
    signature = account.signature;
    gender = account.gender;
    birthday = account.birthday;
  }

  Future<void> _save() async {
    await AccountStore.save(
      AccountProfile(
        phone: account.phone,
        nickname: nickname.trim().isEmpty ? 'Spark 用户' : nickname.trim(),
        signature: signature.trim(),
        gender: gender,
        birthday: birthday,
      ),
    );
    if (mounted) Navigator.pop(context, true);
  }

  Future<void> _editText({
    required String title,
    required String value,
    required ValueChanged<String> onSaved,
    int maxLines = 1,
  }) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => _SingleFieldEditPage(
          title: title,
          initialValue: value,
          maxLines: maxLines,
        ),
      ),
    );
    if (result != null) setState(() => onSaved(result));
  }

  Future<void> _pickGender() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final item in ['男', '女', '不设置'])
                ListTile(
                  dense: true,
                  title: Text(item),
                  onTap: () => Navigator.pop(context, item),
                ),
            ],
          ),
        ),
      ),
    );
    if (result != null) setState(() => gender = result);
  }

  Future<void> _pickBirthday() async {
    final result = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
    );
    if (result != null) {
      setState(() {
        birthday =
            '${result.year}年${result.month.toString().padLeft(2, '0')}月${result.day.toString().padLeft(2, '0')}日';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = account.phone.length >= 8
        ? account.phone.substring(account.phone.length - 8)
        : account.phone;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('编辑个人资料'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text(
              '保存',
              style: TextStyle(
                color: Color(0xFF287B9F),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
        children: [
          _ProfileRow(
            label: '头像',
            valueWidget: CircleAvatar(
              radius: 27,
              backgroundColor: sparkBlueSoft,
              child: Text(
                nickname.isEmpty ? 'S' : nickname.characters.first,
                style: const TextStyle(
                  color: sparkBlue,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            onTap: () {},
          ),
          _ProfileRow(label: 'UID', value: uid, showArrow: false),
          const _ProfileRow(label: '小火花', value: '橙 · 24周'),
          _ProfileRow(
            label: '昵称',
            value: nickname.isEmpty ? '未填写' : nickname,
            onTap: () => _editText(
              title: '昵称',
              value: nickname,
              onSaved: (value) => nickname = value,
            ),
          ),
          _ProfileRow(
            label: '签名',
            value: signature.isEmpty ? '未填写' : signature,
            onTap: () => _editText(
              title: '签名',
              value: signature,
              maxLines: 4,
              onSaved: (value) => signature = value,
            ),
          ),
          _ProfileRow(label: '性别', value: gender, onTap: _pickGender),
          _ProfileRow(label: '生日', value: birthday, onTap: _pickBirthday),
        ],
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  final String label;
  final String? value;
  final Widget? valueWidget;
  final VoidCallback? onTap;
  final bool showArrow;

  const _ProfileRow({
    required this.label,
    this.value,
    this.valueWidget,
    this.onTap,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      constraints: const BoxConstraints(minHeight: 58),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 86,
            child: Text(
              label,
              style: const TextStyle(fontSize: 15, color: Color(0xFF596065)),
            ),
          ),
          Expanded(
            child:
                valueWidget ??
                Text(
                  value ?? '',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15,
                    color: value == '未填写' ? sparkMuted : null,
                    fontWeight: FontWeight.w400,
                  ),
                ),
          ),
          if (showArrow && onTap != null)
            const Icon(
              Icons.chevron_right_rounded,
              size: 17,
              color: Color(0xFFAAB0B3),
            ),
        ],
      ),
    ),
  );
}

class _SingleFieldEditPage extends StatefulWidget {
  final String title;
  final String initialValue;
  final int maxLines;

  const _SingleFieldEditPage({
    required this.title,
    required this.initialValue,
    required this.maxLines,
  });

  @override
  State<_SingleFieldEditPage> createState() => _SingleFieldEditPageState();
}

class _SingleFieldEditPageState extends State<_SingleFieldEditPage> {
  late final TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      centerTitle: true,
      title: Text(widget.title),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, controller.text.trim()),
          child: const Text(
            '保存',
            style: TextStyle(
              color: Color(0xFF287B9F),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 6),
      ],
    ),
    body: Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
      child: TextField(
        controller: controller,
        autofocus: true,
        minLines: widget.maxLines == 1 ? 1 : 4,
        maxLines: widget.maxLines,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        decoration: const InputDecoration(
          hintText: '未填写',
          hintStyle: TextStyle(color: Color(0xFFB2B7BA)),
          filled: true,
          fillColor: Colors.white,
          border: UnderlineInputBorder(),
        ),
      ),
    ),
  );
}
