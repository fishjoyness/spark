import 'package:flutter/material.dart';
import 'pages/assets/assets_page.dart';
import 'pages/decision/decision_page.dart';
import 'pages/growth/growth_page.dart';
import 'pages/life/life_page.dart';
import 'pages/my/my_page.dart';
import 'pages/today/today_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  bool assetsEnabled = false;
  bool decisionEnabled = false;

  void _updateModules(bool assets, bool decision) {
    setState(() {
      assetsEnabled = assets;
      decisionEnabled = decision;
      index = 3 + (assets ? 1 : 0) + (decision ? 1 : 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const TodayPage(),
      const GrowthPage(),
      const LifePage(),
      if (assetsEnabled) const AssetsPage(),
      if (decisionEnabled) const DecisionPage(),
      MyPage(
        assetsEnabled: assetsEnabled,
        decisionEnabled: decisionEnabled,
        onModulesChanged: _updateModules,
      ),
    ];
    final destinations = <NavigationDestination>[
      const NavigationDestination(
        icon: Icon(Icons.today_outlined),
        selectedIcon: Icon(Icons.today_rounded),
        label: '\u4eca\u5929',
      ),
      const NavigationDestination(
        icon: Icon(Icons.trending_up_outlined),
        selectedIcon: Icon(Icons.trending_up_rounded),
        label: '\u6210\u957f',
      ),
      const NavigationDestination(
        icon: Icon(Icons.auto_awesome_mosaic_outlined),
        selectedIcon: Icon(Icons.auto_awesome_mosaic_rounded),
        label: '\u751f\u6d3b',
      ),
      if (assetsEnabled)
        const NavigationDestination(
          icon: Icon(Icons.savings_outlined),
          selectedIcon: Icon(Icons.savings_rounded),
          label: '\u8d44\u4ea7',
        ),
      if (decisionEnabled)
        const NavigationDestination(
          icon: Icon(Icons.balance_outlined),
          selectedIcon: Icon(Icons.balance_rounded),
          label: '\u51b3\u7b56',
        ),
      const NavigationDestination(
        icon: Icon(Icons.person_outline_rounded),
        selectedIcon: Icon(Icons.person_rounded),
        label: '\u6211\u7684',
      ),
    ];

    if (index >= pages.length) index = pages.length - 1;
    return Scaffold(
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: destinations,
      ),
    );
  }
}
