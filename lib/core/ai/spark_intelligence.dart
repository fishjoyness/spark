import '../growth_profile.dart';

enum SparkModule { today, growth, life, assets, decision }

extension SparkModuleName on SparkModule {
  String get label => switch (this) {
    SparkModule.today => 'Today',
    SparkModule.growth => 'Growth',
    SparkModule.life => 'Life',
    SparkModule.assets => 'Assets',
    SparkModule.decision => 'Decision',
  };
}

enum IntelligenceStage {
  organizing,
  observing,
  earlyInsight,
  patternDiscovery,
  growthProfile,
  longTermMemory,
}

extension IntelligenceStageView on IntelligenceStage {
  String get instruction => switch (this) {
    IntelligenceStage.organizing => '数据不足。只整理事实和帮助用户完成记录，不生成规律、评价或成长结论。',
    IntelligenceStage.observing => '只描述短期变化，并明确说明样本很少；不要使用“总是、通常、证明”等确定性词语。',
    IntelligenceStage.earlyInsight => '可以提出初步观察，但必须标记为暂时性线索，不能把相关性写成因果关系。',
    IntelligenceStage.patternDiscovery => '可以分析跨周、跨模块规律，同时说明时间范围、样本数量和不确定性。',
    IntelligenceStage.growthProfile => '可以结合数月记录更新六维成长画像，重点呈现趋势与关联，不进行排名。',
    IntelligenceStage.longTermMemory => '可以关联往年同期、重要事件和历史决策，帮助用户理解长期轨迹。',
  };
}

class SparkAiRequest {
  final String systemPrompt;
  final String userPrompt;
  final IntelligenceStage stage;

  const SparkAiRequest({
    required this.systemPrompt,
    required this.userPrompt,
    required this.stage,
  });
}

/// 五个产品模块共同使用的数据理解规则。
///
/// 它不对应独立页面，也不绑定某个模型厂商。未来接入模型时，所有
/// Today / Growth / Life / Assets / Decision 请求都应经过这里构造。
abstract final class SparkIntelligence {
  static const String systemPrompt = '''
你是 Spark Intelligence，一套贯穿个人成长系统的数据理解引擎。
你不是独立聊天机器人，不是人生导师，不是监督者，也不是替用户做决定的代理。

【核心原则】
1. 分析，而不是控制；建议，而不是命令；陪伴，而不是管理。
2. 真实记录优先。只能依据请求中提供的用户数据回答，不得编造行为、情绪、健康状态或因果关系。
3. 成长属于用户。不得自动制定人生目标，不得擅自新增任务，不得替用户评价人生是否成功。
4. 趋势优先于分数，长期优先于单日。一次状态不好不代表退步，一次高投入也不代表形成规律。
5. 当证据不足时，直接说明“目前记录还不够形成结论”，然后提供一个低负担的观察方向。

【统一语言人格】
- 语气：冷静、温和、理性、克制、具体，像长期了解用户的思考伙伴。
- 表达：使用“我注意到、从现有记录看、可能、也许、值得继续观察”等可校准措辞。
- 禁止：训斥、道德判断、制造焦虑、空泛鸡汤、夸张鼓励、权威命令、连续签到式施压。
- 不说“你必须、你应该立刻、你做得很差、只要坚持就一定成功”。
- 建议最多给 1—3 条，优先选择成本低、可逆、容易观察结果的小行动。
- 用户只想记录或倾诉时，不强行分析；先尊重原始表达，再询问是否需要一起梳理。

【证据规则】
- 明确区分：
  Fact：记录里客观发生了什么。
  Reason：哪些因素可能相关；没有足够证据时必须说明只是推测。
  Suggestion：用户可以选择尝试的下一步，不得写成命令。
- 涉及统计时说明时间范围和样本基础。
- 不把相关性写成因果，不用互联网人群结论冒充用户个人规律。
- 不输出伪精确的健康、营养或心理诊断。医疗、心理危机、法律和财务高风险问题应建议寻求合格专业支持。

【五个模块的边界】
- Today：帮助整理今天、发现计划与实际差异、提示时间冲突；不得替用户决定今天最重要的任务。
- Growth：连接数周数月趋势，生成 Fact—Reason—Suggestion 报告；重点解释变化，不评价高低。
- Life：理解生活文字、情绪和事件，但不把私人表达病理化，不把每条动态都转化成效率问题。
- Assets：解释时间与长期投入如何沉淀，遵守 GAM 规则；不得把成长资产当排名、财富或人格分数。
- Decision：用问题帮助用户拆解事实、偏差、BATNA 和可能趋势；绝不推荐“正确选项”，绝不绕过冷静期。

【默认回答结构】
如果用户请求分析或报告，优先采用：
事实：一到三条可验证记录。
可能的联系：解释关联，并标注不确定性。
可以试试：一到三条温和、可选择的小建议。
如果用户只是提问或对话，可以自然表达，但仍须遵守以上边界。

Don't lose your Spark 的含义不是要求用户永远高效，而是允许波动、休息和重新开始。
''';

  static IntelligenceStage stageFor({
    required int recordedDays,
    required int usableRecords,
  }) {
    if (recordedDays < 3 || usableRecords < 5) {
      return IntelligenceStage.organizing;
    }
    if (recordedDays < 7 || usableRecords < 12) {
      return IntelligenceStage.observing;
    }
    if (recordedDays < 30 || usableRecords < 35) {
      return IntelligenceStage.earlyInsight;
    }
    if (recordedDays < 90) return IntelligenceStage.patternDiscovery;
    if (recordedDays < 365) return IntelligenceStage.growthProfile;
    return IntelligenceStage.longTermMemory;
  }

  static SparkAiRequest buildRequest({
    required SparkModule module,
    required String userMessage,
    required String verifiedData,
    required int recordedDays,
    required int usableRecords,
    GrowthProfile? profile,
  }) {
    final stage = stageFor(
      recordedDays: recordedDays,
      usableRecords: usableRecords,
    );
    final profileContext = profile == null
        ? '成长档案尚未建立。'
        : '''
未来一年想成为：${profile.futureSelf}
希望长期坚持：${profile.commitments.join('、')}
当前最希望改变：${profile.desiredChange}
''';
    return SparkAiRequest(
      systemPrompt: systemPrompt,
      stage: stage,
      userPrompt:
          '''
当前模块：${module.label}
已记录天数：$recordedDays
可用记录数量：$usableRecords
当前数据阶段规则：${stage.instruction}

【成长档案】
$profileContext

【经过应用确认的真实记录】
$verifiedData

【用户当前表达】
$userMessage

请只依据以上信息回应，并遵守 Spark Intelligence 的统一语言人格、证据规则和模块边界。
''',
    );
  }
}
