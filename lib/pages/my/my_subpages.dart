import 'package:flutter/material.dart';

import '../../core/account_store.dart';
import '../../widgets/common/spark_ui.dart';

class AccountAndLoginPage extends StatelessWidget {
  const AccountAndLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = AccountStore.current;
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('账号与登录')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
        children: [
          SparkCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: Column(
              children: [
                _PlainRow(title: '昵称', value: profile?.nickname ?? 'Spark 用户'),
                const Divider(height: 1),
                _PlainRow(title: '手机号', value: profile?.phone ?? '未绑定'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SparkCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: Column(
              children: [
                _PlainRow(
                  title: '切换账号',
                  onTap: () => _message(context, '账号切换将在云端账号接入后启用。'),
                ),
                const Divider(height: 1),
                _PlainRow(
                  title: '退出登录',
                  titleColor: const Color(0xFFC65F5F),
                  onTap: () => _confirmLogout(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('退出登录？'),
        content: const Text('本机未同步的内容会继续保留。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _message(context, '后端账号接入后将在这里安全退出。');
            },
            child: const Text('退出'),
          ),
        ],
      ),
    );
  }
}

class LoginDevicesPage extends StatelessWidget {
  const LoginDevicesPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(centerTitle: true, title: const Text('登录设备')),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
      children: const [
        SparkCard(
          child: Column(
            children: [
              _DeviceRow(
                name: 'Android 手机',
                detail: '当前设备 · 今天 20:42',
                current: true,
              ),
              Divider(height: 18),
              _DeviceRow(name: 'Windows 电脑', detail: '上海 · 今天 19:16'),
            ],
          ),
        ),
      ],
    ),
  );
}

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(centerTitle: true, title: const Text('帮助中心')),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
      children: const [
        SparkCard(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          child: Column(
            children: [
              _PlainRow(title: '如何开始使用 Spark'),
              Divider(height: 1),
              _PlainRow(title: '多设备数据没有同步'),
              Divider(height: 1),
              _PlainRow(title: '如何导出成长档案'),
              Divider(height: 1),
              _PlainRow(title: '小火花如何变化'),
              Divider(height: 1),
              _PlainRow(title: '联系支持'),
            ],
          ),
        ),
      ],
    ),
  );
}

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final controller = TextEditingController();
  String category = '功能建议';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      centerTitle: true,
      title: const Text('反馈与建议'),
      actions: [
        IconButton(
          tooltip: '提交',
          onPressed: () {
            if (controller.text.trim().isEmpty) return;
            Navigator.pop(context);
          },
          icon: const Icon(Icons.check_rounded, size: 22, color: sparkGreen),
        ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
      children: [
        Wrap(
          spacing: 8,
          children: ['功能建议', '使用问题', '数据问题']
              .map(
                (item) => ChoiceChip(
                  showCheckmark: false,
                  label: Text(item),
                  selected: category == item,
                  onSelected: (_) => setState(() => category = item),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          autofocus: true,
          minLines: 7,
          maxLines: 12,
          decoration: const InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(),
          ),
        ),
      ],
    ),
  );
}

class AboutSparkPage extends StatelessWidget {
  const AboutSparkPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: Column(
      children: [
        const SizedBox(height: 34),
        Image.asset('assets/images/spark_mark.png', width: 72, height: 72),
        const SizedBox(height: 10),
        const Text('Spark', style: TextStyle(fontSize: 20)),
        const Text('V1.0.0', style: TextStyle(color: sparkMuted)),
        const SizedBox(height: 40),
        const Divider(height: 1),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              _PlainRow(
                title: '软件更新',
                value: '已是最新版本',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SoftwareUpdatePage()),
                ),
              ),
              const Divider(height: 1),
              _PlainRow(
                title: '协议与政策',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AgreementsPage()),
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        const Text(
          '由个人开发者独立开发',
          style: TextStyle(fontSize: 11, color: sparkMuted),
        ),
        const SizedBox(height: 28),
      ],
    ),
  );
}

class SoftwareUpdatePage extends StatelessWidget {
  const SoftwareUpdatePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(centerTitle: true, title: const Text('软件更新')),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(18, 28, 18, 30),
      children: [
        Center(
          child: Image.asset(
            'assets/images/spark_mark.png',
            width: 68,
            height: 68,
          ),
        ),
        const SizedBox(height: 12),
        const Center(child: Text('Spark  V1.0.0')),
        const SizedBox(height: 28),
        const SparkCard(
          child: Column(
            children: [
              Text('已是最新版本', style: TextStyle(fontSize: 16)),
              SizedBox(height: 5),
              Text(
                '当前没有可用更新',
                style: TextStyle(fontSize: 11, color: sparkMuted),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class AgreementsPage extends StatelessWidget {
  const AgreementsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(centerTitle: true, title: const Text('协议与政策')),
    body: ListView(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      children: [
        _PlainRow(
          title: '产品与服务使用协议',
          onTap: () => _openLegal(
            context,
            title: '产品与服务使用协议',
            sections: _serviceSections,
          ),
        ),
        const Divider(height: 1),
        _PlainRow(
          title: 'Spark 内容平台公约',
          onTap: () => _openLegal(
            context,
            title: 'Spark 内容平台公约',
            sections: _contentSections,
          ),
        ),
        const Divider(height: 1),
        _PlainRow(
          title: '隐私协议',
          onTap: () =>
              _openLegal(context, title: '隐私协议', sections: _privacySections),
        ),
      ],
    ),
  );

  static void _openLegal(
    BuildContext context, {
    required String title,
    required List<({String heading, String body})> sections,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LegalDocumentPage(title: title, sections: sections),
      ),
    );
  }
}

class LegalDocumentPage extends StatelessWidget {
  final String title;
  final List<({String heading, String body})> sections;

  const LegalDocumentPage({
    super.key,
    required this.title,
    required this.sections,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(centerTitle: true, title: Text(title)),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 34),
      children: [
        Text(title, style: const TextStyle(fontSize: 23)),
        const SizedBox(height: 8),
        const Text(
          '更新日期：2026年7月29日',
          style: TextStyle(fontSize: 11, color: sparkMuted),
        ),
        const SizedBox(height: 18),
        for (var i = 0; i < sections.length; i++) ...[
          Text(
            '${i + 1}. ${sections[i].heading}',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Text(
            sections[i].body,
            style: const TextStyle(fontSize: 13.5, height: 1.75),
          ),
          if (i != sections.length - 1) const SizedBox(height: 20),
        ],
      ],
    ),
  );
}

const _serviceSections = <({String heading, String body})>[
  (
    heading: '协议范围',
    body:
        '本协议适用于个人开发者提供的 Spark 应用及相关同步服务。使用或注册 Spark，即表示你已阅读并同意本协议。若你不同意其中任何内容，请停止注册或使用。',
  ),
  (
    heading: '服务内容',
    body:
        'Spark 提供 Today、Growth、Life、Assets、Decision 等个人记录与成长管理能力。产品当前不提供社交、公开主页、关注、私信、排行榜或面向其他用户的内容发布功能，也不提供个性化广告服务。',
  ),
  (
    heading: '账号与同步',
    body:
        '你应使用本人可正常接收验证信息的手机号注册，并妥善保管账号凭证。账号仅限本人使用。跨设备同步以同一账号为识别依据；因网络中断产生的未同步内容会优先保留在本机。',
  ),
  (
    heading: '用户内容',
    body:
        '你对自行记录的文字、图片、链接与其他内容负责。相关内容默认仅用于你的个人空间，不向其他用户展示。你不得利用 Spark 存储违法犯罪、侵害他人合法权益或危害网络安全的内容。',
  ),
  (
    heading: 'AI 与分析',
    body:
        'AI 功能只用于整理记录、发现趋势与提供建议，不替你作出医疗、法律、财务或人生决定。AI 输出可能不完整或有误，你应结合真实情况独立判断。',
  ),
  (
    heading: '服务变更与责任',
    body:
        '个人开发者会尽力维护服务稳定和数据安全，但设备故障、网络中断、不可抗力或第三方基础设施异常可能影响使用。重大变更会通过应用内说明告知；用户可在变更生效前停止使用并申请导出或删除数据。',
  ),
];

const _contentSections = <({String heading, String body})>[
  (
    heading: '仅属于你的记录空间',
    body: 'Spark 没有社区、公开动态或陌生人互动。Life、行为日志、决策卡片及其他记录默认仅本人可见，不会因为保存而自动公开。',
  ),
  (
    heading: '内容边界',
    body:
        '不得利用 Spark 制作、复制或存储违反法律法规、危害国家安全、宣扬暴力恐怖、淫秽色情、侵害未成年人、侵犯他人隐私或知识产权、实施诈骗或破坏网络安全的内容。',
  ),
  (
    heading: '真实与尊重',
    body: '即使内容仅本人可见，也请尊重他人的隐私、肖像、名誉和著作权。未经授权，不应记录或上传他人的敏感个人信息、私密影像或受保护作品。',
  ),
  (
    heading: '处置原则',
    body:
        '若依法收到有权机关要求，或发现内容明显涉及违法犯罪、系统攻击与他人权益侵害，Spark 可在法律要求的范围内采取限制功能、保全证据或配合处理等必要措施。',
  ),
];

const _privacySections = <({String heading, String body})>[
  (
    heading: '我们处理哪些信息',
    body:
        '为完成账号登录与多设备同步，可能处理手机号、昵称和设备登录信息；为提供核心功能，会处理你主动记录的任务、日志、状态、Life 内容、成长报告、资产与决策记录；只有在你主动选择时才读取相册、相机或通知权限。',
  ),
  (
    heading: '处理目的与最小必要',
    body:
        '上述信息仅用于账号验证、保存与同步、生成你主动使用的统计和 AI 分析、故障排查及安全防护。Spark 不使用这些数据制作广告画像，不向你提供基于商业推广的个性化服务，也不会因你拒绝非必要权限而停止基础记录功能。',
  ),
  (
    heading: '私有与隔离',
    body:
        '每个账号的数据在逻辑上独立存储，其他用户无法查看。Spark 不提供公开分享或社交入口。开发者不会以日常运营为目的人工阅读你的私人记录；仅在你明确授权排查故障、履行法定义务或应对安全事件时，才在最小范围内访问必要信息并保留操作记录。',
  ),
  (
    heading: '存储与安全',
    body:
        '同步服务上线时将采用传输加密、分账号访问控制、最小权限和备份保护。请注意：仅有前端界面不能构成“任何人绝对无法访问”的技术保证；正式上线前应完成后端加密、密钥管理、权限审计和安全测试，并以实际实现更新本协议。',
  ),
  (
    heading: '你的权利',
    body:
        '你可以查看、更正、导出或删除自己的记录，管理相册、相机、通知等系统权限，并可申请注销账号。账号注销后，除法律另有要求或备份安全周期所必需外，相关个人信息将删除或匿名化。',
  ),
  (
    heading: '共享与第三方',
    body:
        'Spark 不出售个人信息。确需使用云存储、短信验证或 AI 服务商时，将只传递实现相应功能所必需的数据，并在接入前明确列出第三方名称、处理目的、信息类型和隐私规则，依法取得同意。',
  ),
  (
    heading: '未成年人',
    body:
        '未满十四周岁的用户应在监护人同意和指导下使用。产品不会利用成长记录诱导沉迷或进行商业化画像；如发现未经监护人同意处理儿童个人信息，将及时停止并删除。',
  ),
];

class _DeviceRow extends StatelessWidget {
  final String name;
  final String detail;
  final bool current;

  const _DeviceRow({
    required this.name,
    required this.detail,
    this.current = false,
  });

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name),
            const SizedBox(height: 3),
            Text(
              detail,
              style: const TextStyle(fontSize: 11, color: sparkMuted),
            ),
          ],
        ),
      ),
      if (current)
        const Text('当前', style: TextStyle(fontSize: 11, color: sparkGreen)),
    ],
  );
}

class _PlainRow extends StatelessWidget {
  final String title;
  final String? value;
  final Color? titleColor;
  final VoidCallback? onTap;

  const _PlainRow({
    required this.title,
    this.value,
    this.titleColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    dense: true,
    visualDensity: const VisualDensity(vertical: -3),
    title: Text(title, style: TextStyle(color: titleColor)),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (value != null)
          Text(value!, style: const TextStyle(fontSize: 11, color: sparkMuted)),
        const SizedBox(width: 4),
        const Icon(Icons.chevron_right_rounded, size: 18),
      ],
    ),
    onTap: onTap,
  );
}

void _message(BuildContext context, String value) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
}
