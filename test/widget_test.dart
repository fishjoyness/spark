import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spark_app/core/ai/spark_intelligence.dart';
import 'package:spark_app/core/growth_day.dart';
import 'package:spark_app/main.dart';

void main() {
  test('Spark day rolls over at 04:00 and week numbers keep growing', () {
    expect(sparkDay(DateTime(2026, 7, 29, 3, 59)), DateTime(2026, 7, 28));
    expect(sparkDay(DateTime(2026, 7, 29, 4)), DateTime(2026, 7, 29));
    expect(sparkWeekOfYear(DateTime(2026, 7, 29)), 31);
  });

  testWidgets('Account gate registers phone, password and nickname', (
    tester,
  ) async {
    await tester.pumpWidget(
      const SparkApp(showAccount: true, showOnboarding: false),
    );
    expect(find.text('欢迎回来'), findsOneWidget);

    await tester.tap(find.text('注册'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('account-nickname')),
      '小火花用户',
    );
    await tester.enterText(
      find.byKey(const ValueKey('account-phone')),
      '13800138000',
    );
    await tester.enterText(
      find.byKey(const ValueKey('account-password')),
      'spark123',
    );
    await tester.tap(find.text('创建账户'));
    await tester.pumpAndSettle();

    expect(find.text('状态评估'), findsOneWidget);
    expect(find.text('任务规划'), findsOneWidget);
  });

  testWidgets('First launch builds a growth profile before opening Today', (
    tester,
  ) async {
    await tester.pumpWidget(const SparkApp(showOnboarding: true));
    expect(find.text('\u6b22\u8fce\u6765\u5230 Spark'), findsOneWidget);
    expect(find.text('\u5927\u7ea6\u4e24\u5206\u949f'), findsOneWidget);
    await tester.tap(
      find.text('\u5f00\u59cb\u5efa\u7acb\u6210\u957f\u6863\u6848'),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('future-self-input')),
      '\u6210\u4e3a\u80fd\u591f\u72ec\u7acb\u5b8c\u6210\u4ea7\u54c1\u3001\u4e5f\u80fd\u7167\u987e\u597d\u8eab\u4f53\u7684\u4eba',
    );
    await tester.tap(find.text('\u7ee7\u7eed'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('\u9605\u8bfb'));
    await tester.tap(find.text('\u8fd0\u52a8'));
    await tester.tap(find.text('\u4e13\u4e1a\u5b66\u4e60'));
    await tester.tap(find.text('\u7ee7\u7eed'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('desired-change-input')),
      '\u6539\u5584\u7761\u7720\u548c\u65f6\u95f4\u4f7f\u7528\u65b9\u5f0f',
    );
    await tester.tap(find.text('\u7ee7\u7eed'));
    await tester.pumpAndSettle();
    expect(
      find.text('\u6210\u957f\u6863\u6848\u5df2\u7ecf\u5efa\u7acb'),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.textContaining(
        '\u7b2c\u4e00\u5929\u4e0d\u4f1a\u751f\u6210 AI \u62a5\u544a',
      ),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.textContaining(
        '\u7b2c\u4e00\u5929\u4e0d\u4f1a\u751f\u6210 AI \u62a5\u544a',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('\u8fdb\u5165\u4eca\u5929'));
    await tester.pumpAndSettle();
    expect(find.text('\u72b6\u6001\u8bc4\u4f30'), findsOneWidget);
    expect(find.text('\u4efb\u52a1\u89c4\u5212'), findsOneWidget);
  });

  test('Spark Intelligence is shared, staged, and evidence grounded', () {
    final request = SparkIntelligence.buildRequest(
      module: SparkModule.decision,
      userMessage: '\u6211\u8be5\u9009\u54ea\u4e00\u4e2a\uff1f',
      verifiedData:
          '\u76ee\u524d\u53ea\u6709\u4e00\u6761\u51b3\u7b56\u5361\u3002',
      recordedDays: 1,
      usableRecords: 1,
    );
    expect(request.stage, IntelligenceStage.organizing);
    expect(
      request.systemPrompt,
      contains('\u5206\u6790\uff0c\u800c\u4e0d\u662f\u63a7\u5236'),
    );
    expect(
      request.systemPrompt,
      contains('\u7edd\u4e0d\u63a8\u8350\u201c\u6b63\u786e\u9009\u9879\u201d'),
    );
    expect(request.userPrompt, contains('\u6570\u636e\u4e0d\u8db3'));
  });

  testWidgets('Spark opens on Today', (tester) async {
    await tester.pumpWidget(const SparkApp());
    expect(find.text('\u4eca\u5929'), findsWidgets);
    expect(find.text('\u72b6\u6001\u8bc4\u4f30'), findsOneWidget);
    expect(find.text('\u4efb\u52a1\u89c4\u5212'), findsOneWidget);
    expect(find.text('\u884c\u4e3a\u65e5\u5fd7'), findsOneWidget);
    expect(find.text('\u6bcf\u65e5\u72b6\u6001'), findsOneWidget);
  });

  testWidgets('task checkbox updates completion rate', (tester) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u4efb\u52a1\u89c4\u5212'));
    await tester.pumpAndSettle();
    expect(find.text('25%  (1/4)'), findsOneWidget);
    await tester.tap(
      find.text('\u63a8\u8fdb\u540e\u7aef\u63a5\u53e3\u6d4b\u8bd5'),
    );
    await tester.pump();
    expect(find.text('50%  (2/4)'), findsOneWidget);
  });

  testWidgets('reminder composer opens and closes without framework errors', (
    tester,
  ) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u4efb\u52a1\u89c4\u5212'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('add-reminder')));
    await tester.pumpAndSettle();
    expect(find.text('\u65b0\u5efa\u63d0\u9192'), findsOneWidget);
    await tester.enterText(
      find.byType(TextField).last,
      '\u5e26\u4e0a\u82f1\u8bed\u4e66',
    );
    await tester.tap(find.text('\u4fdd\u5b58').last);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('\u5e26\u4e0a\u82f1\u8bed\u4e66'), findsOneWidget);
  });

  testWidgets('history button opens calendar', (tester) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u5386\u53f2\u590d\u76d8'));
    await tester.pumpAndSettle();
    expect(
      find.text('\u9009\u62e9\u8981\u56de\u987e\u7684\u4e00\u5929'),
      findsOneWidget,
    );
  });

  testWidgets('Growth shows long-term assets and trends', (tester) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u6210\u957f'));
    await tester.pumpAndSettle();
    expect(find.text('\u5c0f\u706b\u82b1'), findsOneWidget);
    expect(find.text('\u8d44\u4ea7'), findsOneWidget);
    expect(find.text('\u8d8b\u52bf'), findsOneWidget);
  });

  testWidgets('Growth report opens its generated report', (tester) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u6210\u957f'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('\u6210\u957f\u62a5\u544a'));
    await tester.pumpAndSettle();
    expect(find.text('\u5468\u5ea6'), findsOneWidget);
    expect(find.text('\u80fd\u91cf\u70ed\u529b\u56fe'), findsOneWidget);
    await tester.tap(find.text('\u7b2c${sparkWeekOfYear()}\u5468'));
    await tester.pumpAndSettle();
    expect(find.text('\u7b2c1\u5468'), findsOneWidget);
    await tester.tap(find.text('\u7b2c1\u5468'));
    await tester.pumpAndSettle();
    expect(find.text('\u7b2c1\u5468'), findsOneWidget);
  });

  testWidgets(
    'HWPL and review editors close without overlay lifecycle errors',
    (tester) async {
      await tester.pumpWidget(const SparkApp());
      final slider = find.byType(Slider).first;
      await tester.drag(slider, const Offset(90, 0));
      await tester.pump();
      expect(tester.takeException(), isNull);

      await tester.tap(find.textContaining('Keep').first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).last, '继续推进核心任务');
      await tester.tap(find.text('保存').last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('任务规划'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Action log continues through the 04:00 Spark-day boundary', (
    tester,
  ) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('行为日志'));
    await tester.pumpAndSettle();
    final logList = find.byType(ListView).last;
    for (var i = 0; i < 5; i++) {
      await tester.drag(logList, const Offset(0, -500));
      await tester.pump();
    }
    expect(find.text('02:00–04:00'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('My management entries open independent pages', (tester) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u6211\u7684'));
    await tester.pumpAndSettle();
    expect(find.text('Spark Labs'), findsNothing);
    final accountRow = find.ancestor(
      of: find.text('\u8d26\u53f7\u4e0e\u767b\u5f55'),
      matching: find.byType(ListTile),
    );
    await tester.scrollUntilVisible(
      accountRow,
      450,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(accountRow);
    await tester.pumpAndSettle();
    await tester.tap(accountRow);
    await tester.pumpAndSettle();
    expect(find.text('\u5207\u6362\u8d26\u53f7'), findsOneWidget);
    expect(find.text('\u9000\u51fa\u767b\u5f55'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    final aboutRow = find.ancestor(
      of: find.text('\u5173\u4e8e Spark'),
      matching: find.byType(ListTile),
    );
    await tester.scrollUntilVisible(
      aboutRow,
      450,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(aboutRow);
    await tester.pumpAndSettle();
    await tester.tap(aboutRow);
    await tester.pumpAndSettle();
    expect(find.text('\u8f6f\u4ef6\u66f4\u65b0'), findsOneWidget);
    expect(find.text('\u534f\u8bae\u4e0e\u653f\u7b56'), findsOneWidget);
    await tester.tap(find.text('\u534f\u8bae\u4e0e\u653f\u7b56'));
    await tester.pumpAndSettle();
    expect(find.text('产品与服务使用协议'), findsOneWidget);
    expect(find.text('Spark 内容平台公约'), findsOneWidget);
    expect(find.text('隐私协议'), findsOneWidget);
  });

  testWidgets('Life opens a full-screen editor and publishes a record', (
    tester,
  ) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u751f\u6d3b'));
    await tester.pumpAndSettle();
    expect(find.text('\u53bb\u5e74\u4eca\u65e5'), findsOneWidget);
    await tester.tap(find.byTooltip('\u8bb0\u5f55\u751f\u6d3b'));
    await tester.pumpAndSettle();
    expect(
      find.text('\u6b64\u523b\u7684\u5fc3\u60c5\u662f\u4ec0\u4e48\uff1f'),
      findsOneWidget,
    );
    expect(
      find.text(
        '\u8fd9\u6761\u8bb0\u5f55\u5c5e\u4e8e\u54ea\u4e2a\u4e3b\u9898\uff1f',
      ),
      findsOneWidget,
    );
    await tester.enterText(
      find.byType(TextField).last,
      '\u4eca\u5929\u7559\u4e0b\u4e86\u4e00\u4e2a\u771f\u5b9e\u7684\u751f\u6d3b\u7247\u6bb5\u3002',
    );
    await tester.tap(find.text('\u4fdd\u5b58').first);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text(
        '\u4eca\u5929\u7559\u4e0b\u4e86\u4e00\u4e2a\u771f\u5b9e\u7684\u751f\u6d3b\u7247\u6bb5\u3002',
      ),
      450,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.text(
        '\u4eca\u5929\u7559\u4e0b\u4e86\u4e00\u4e2a\u771f\u5b9e\u7684\u751f\u6d3b\u7247\u6bb5\u3002',
      ),
      findsOneWidget,
    );
  });

  testWidgets('My opens the effective growth week guide', (tester) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u6211\u7684'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('24 \u5468'));
    await tester.pumpAndSettle();
    expect(find.text('24'), findsOneWidget);
    expect(
      find.text('\u6709\u6548\u6210\u957f\u5468 \u00b7 \u6a59'),
      findsOneWidget,
    );
  });

  testWidgets('My enables Assets and Decision navigation modules', (
    tester,
  ) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u6211\u7684'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('\u8d44\u4ea7 Assets'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('\u8d44\u4ea7 Assets'));
    await tester.pumpAndSettle();
    expect(find.text('\u8d44\u4ea7'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('\u51b3\u7b56 Decision'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('\u51b3\u7b56 Decision'));
    await tester.pumpAndSettle();
    expect(find.text('\u51b3\u7b56'), findsOneWidget);
  });

  testWidgets('Assets shows growth archive and adds reverse accounting', (
    tester,
  ) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u6211\u7684'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('\u8d44\u4ea7 Assets'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('\u8d44\u4ea7 Assets'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('\u8d44\u4ea7'));
    await tester.pumpAndSettle();

    expect(find.text('\u4f60\u7684\u4eba\u751f\u8d44\u4ea7'), findsOneWidget);
    expect(find.text('\u65f6\u95f4'), findsOneWidget);
    expect(find.text('\u6210\u957f'), findsWidgets);

    await tester.tap(find.text('\u53cd\u5411\u8bb0\u8d26').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('\u6dfb\u52a0\u53cd\u5411\u8bb0\u8d26'));
    await tester.pumpAndSettle();
    expect(find.text('\u8bb0\u5f55\u53d6\u820d'), findsOneWidget);
    await tester.enterText(
      find.byType(TextField).at(0),
      '\u6ca1\u6709\u56e0\u4e3a\u6253\u6298\u8d2d\u4e70\u4e0d\u9700\u8981\u7684\u8033\u673a',
    );
    await tester.enterText(find.byType(TextField).at(1), '399');
    await tester.tap(find.text('\u4fdd\u5b58'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text(
        '\u6ca1\u6709\u56e0\u4e3a\u6253\u6298\u8d2d\u4e70\u4e0d\u9700\u8981\u7684\u8033\u673a',
      ),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.text(
        '\u6ca1\u6709\u56e0\u4e3a\u6253\u6298\u8d2d\u4e70\u4e0d\u9700\u8981\u7684\u8033\u673a',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Decision opens archive with analysis collapsed by default', (
    tester,
  ) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u6211\u7684'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('\u51b3\u7b56 Decision'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('\u51b3\u7b56 Decision'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('\u51b3\u7b56'));
    await tester.pumpAndSettle();

    expect(find.text('\u601d\u8003\u4e2d'), findsOneWidget);
    expect(find.text('\u5df2\u51b3\u5b9a'), findsOneWidget);
    expect(find.text('\u5f85\u56de\u671b'), findsOneWidget);
    await tester.tap(
      find.text(
        '\u662f\u5426\u63a5\u53d7\u4e00\u4efd\u9700\u8981\u79bb\u5f00\u73b0\u5728\u57ce\u5e02\u7684\u5de5\u4f5c\uff1f',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('\u7ed3\u6784\u5316\u601d\u8003'), findsOneWidget);
    expect(
      find.text(
        '\u54ea\u4e9b\u662f\u5df2\u7ecf\u53d1\u751f\u4e14\u65e0\u6cd5\u6539\u53d8\u7684\u5ba2\u89c2\u4e8b\u5b9e\uff1f',
      ),
      findsNothing,
    );
    final firstPrinciples = find.text('\u7b2c\u4e00\u6027\u539f\u7406');
    final detailScrollable = find
        .ancestor(of: firstPrinciples, matching: find.byType(Scrollable))
        .first;
    await tester.scrollUntilVisible(
      firstPrinciples,
      120,
      scrollable: detailScrollable,
    );
    await tester.pumpAndSettle();
    await tester.tap(firstPrinciples);
    await tester.pumpAndSettle();
    expect(
      find.text(
        '\u54ea\u4e9b\u662f\u5df2\u7ecf\u53d1\u751f\u4e14\u65e0\u6cd5\u6539\u53d8\u7684\u5ba2\u89c2\u4e8b\u5b9e\uff1f',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Decision creates a new card and starts cooling period', (
    tester,
  ) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u6211\u7684'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('\u51b3\u7b56 Decision'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('\u51b3\u7b56 Decision'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('\u51b3\u7b56'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('\u521b\u5efa\u91cd\u5927\u51b3\u7b56'));
    await tester.pumpAndSettle();

    expect(find.text('\u521b\u5efa\u91cd\u5927\u51b3\u7b56'), findsOneWidget);
    await tester.enterText(
      find.byType(TextField).hitTestable().first,
      '\u662f\u5426\u5f00\u59cb\u4e00\u9879\u65b0\u7684\u957f\u671f\u7814\u7a76\uff1f',
    );
    await tester.tap(find.text('\u7ee7\u7eed'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField).hitTestable().first,
      '\u9700\u8981\u5728\u672c\u5468\u786e\u5b9a\u4e0b\u534a\u5e74\u7684\u65f6\u95f4\u6295\u5165\u3002',
    );
    await tester.tap(find.text('\u7ee7\u7eed'));
    await tester.pumpAndSettle();
    expect(
      find.text('\u7ed9\u91cd\u8981\u9009\u62e9\u4e00\u70b9\u65f6\u95f4'),
      findsOneWidget,
    );
    await tester.tap(
      find.text('\u5efa\u7acb\u51b3\u7b56\u5e76\u5f00\u59cb\u51b7\u9759\u671f'),
    );
    await tester.pumpAndSettle();

    expect(
      find.text(
        '\u662f\u5426\u5f00\u59cb\u4e00\u9879\u65b0\u7684\u957f\u671f\u7814\u7a76\uff1f',
      ),
      findsOneWidget,
    );
    expect(find.text('\u5269\u4f59 24\u5c0f\u65f6'), findsOneWidget);
  });

  testWidgets('My opens system appearance settings', (tester) async {
    await tester.pumpWidget(const SparkApp());
    await tester.tap(find.text('\u6211\u7684'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('\u7cfb\u7edf\u8bbe\u7f6e'));
    await tester.pumpAndSettle();
    expect(find.text('\u5916\u89c2\u4e0e\u9605\u8bfb'), findsOneWidget);
    expect(find.text('\u5b57\u4f53\u5927\u5c0f'), findsOneWidget);
    expect(find.text('\u8ddf\u968f\u7cfb\u7edf'), findsOneWidget);
  });
}
