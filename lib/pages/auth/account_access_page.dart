import 'package:flutter/material.dart';

import '../../core/account_profile.dart';
import '../../widgets/common/spark_ui.dart';

class AccountAccessPage extends StatefulWidget {
  final Future<void> Function(AccountProfile profile) onComplete;

  const AccountAccessPage({super.key, required this.onComplete});

  @override
  State<AccountAccessPage> createState() => _AccountAccessPageState();
}

class _AccountAccessPageState extends State<AccountAccessPage> {
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _nickname = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _register = false;
  bool _obscure = true;
  bool _saving = false;

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    _nickname.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await widget.onComplete(
      AccountProfile(
        phone: _phone.text.trim(),
        nickname: _register ? _nickname.text.trim() : 'Spark 用户',
      ),
    );
    if (mounted) setState(() => _saving = false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    child: Image.asset(
                      'assets/images/spark_mark.png',
                      width: 74,
                      height: 74,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Don’t lose your Spark.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: sparkInk,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _register ? '创建你的成长账户' : '欢迎回来',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: sparkMuted),
                  ),
                  const SizedBox(height: 28),
                  Container(
                    height: 40,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F2F2),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Row(
                      children: [
                        _ModeButton(
                          label: '登录',
                          selected: !_register,
                          onTap: () => setState(() => _register = false),
                        ),
                        _ModeButton(
                          label: '注册',
                          selected: _register,
                          onTap: () => setState(() => _register = true),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (_register) ...[
                    TextFormField(
                      key: const ValueKey('account-nickname'),
                      controller: _nickname,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: '昵称',
                        prefixIcon: Icon(Icons.person_outline_rounded),
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      validator: (value) =>
                          (value?.trim().isEmpty ?? true) ? '请起一个你喜欢的名字' : null,
                    ),
                    const SizedBox(height: 12),
                  ],
                  TextFormField(
                    key: const ValueKey('account-phone'),
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: '手机号',
                      prefixIcon: Icon(Icons.phone_iphone_rounded),
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    validator: (value) {
                      final phone = value?.replaceAll(RegExp(r'\s'), '') ?? '';
                      if (!RegExp(r'^1\d{10}$').hasMatch(phone)) {
                        return '请输入 11 位手机号';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    key: const ValueKey('account-password'),
                    controller: _password,
                    obscureText: _obscure,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: '密码',
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      border: const OutlineInputBorder(),
                      isDense: true,
                      suffixIcon: IconButton(
                        tooltip: _obscure ? '显示密码' : '隐藏密码',
                        onPressed: () => setState(() => _obscure = !_obscure),
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                    validator: (value) =>
                        (value?.length ?? 0) < 6 ? '密码至少 6 位' : null,
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 46,
                    child: FilledButton(
                      onPressed: _saving ? null : _submit,
                      style: FilledButton.styleFrom(
                        backgroundColor: sparkBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(11),
                        ),
                      ),
                      child: _saving
                          ? const _LoadingDots(color: Colors.white)
                          : Text(_register ? '创建账户' : '登录'),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    '手机号将用于以后在不同设备恢复同一份成长档案',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: sparkMuted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _ModeButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ModeButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Expanded(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .05),
                    blurRadius: 8,
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? sparkBlue : sparkMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ),
  );
}

class _LoadingDots extends StatefulWidget {
  final Color color;

  const _LoadingDots({required this.color});

  @override
  State<_LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<_LoadingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (_, _) => Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final active = (controller.value * 3).floor() % 3 == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: active ? 8 : 6,
          height: active ? 8 : 6,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: widget.color.withValues(alpha: active ? 1 : .45),
            shape: BoxShape.circle,
          ),
        );
      }),
    ),
  );
}
