import 'package:flutter/material.dart';
import 'core/account_profile.dart';
import 'core/account_store.dart';
import 'core/app_settings.dart';
import 'core/growth_profile.dart';
import 'core/growth_profile_store.dart';
import 'home_page.dart';
import 'pages/auth/account_access_page.dart';
import 'pages/onboarding/onboarding_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final account = await AccountStore.load();
  final profile = await GrowthProfileStore.load();
  runApp(
    SparkApp(showAccount: account == null, showOnboarding: profile == null),
  );
}

class SparkApp extends StatefulWidget {
  final bool showAccount;
  final bool showOnboarding;

  const SparkApp({
    super.key,
    this.showAccount = false,
    this.showOnboarding = false,
  });

  @override
  State<SparkApp> createState() => _SparkAppState();
}

class _SparkAppState extends State<SparkApp> {
  late bool _showAccount;
  late bool _showOnboarding;

  @override
  void initState() {
    super.initState();
    _showAccount = widget.showAccount;
    _showOnboarding = widget.showOnboarding;
  }

  Future<void> _completeAccount(AccountProfile profile) async {
    await AccountStore.save(profile);
    if (!mounted) return;
    setState(() => _showAccount = false);
  }

  Future<void> _completeOnboarding(GrowthProfile profile) async {
    await GrowthProfileStore.save(profile);
    if (!mounted) return;
    setState(() => _showOnboarding = false);
  }

  ThemeData _theme(Brightness brightness) {
    const sparkBlue = Color(0xFF4D9BC6);
    final dark = brightness == Brightness.dark;
    final ink = dark ? const Color(0xFFF2F3F2) : const Color(0xFF232629);
    final background = dark ? const Color(0xFF17191A) : const Color(0xFFF7F7F5);
    final surface = dark ? const Color(0xFF242728) : Colors.white;
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: 'HarmonyOS_Sans',
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: sparkBlue,
        surface: surface,
        brightness: brightness,
      ),
      textTheme: TextTheme(
        headlineSmall: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w600,
          color: ink,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: ink,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: ink,
        ),
        bodyLarge: TextStyle(fontSize: 15, height: 1.35, color: ink),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.34,
          color: dark ? const Color(0xFFC6CACA) : const Color(0xFF555B60),
        ),
        labelMedium: TextStyle(
          fontSize: 12.5,
          height: 1.25,
          color: dark ? const Color(0xFF9EA4A5) : const Color(0xFF858B90),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'HarmonyOS_Sans',
          fontSize: 19,
          fontWeight: FontWeight.w500,
          color: ink,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: dark ? 0 : .3,
        shadowColor: Colors.black.withValues(alpha: .035),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: surface,
        indicatorColor: dark
            ? const Color(0xFF294554)
            : const Color(0xFFE6F1F6),
        labelTextStyle: const WidgetStatePropertyAll(TextStyle(fontSize: 11)),
      ),
      dividerColor: dark ? const Color(0xFF383C3D) : const Color(0xFFE8E9E7),
    );
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: AppSettings.instance,
    builder: (context, _) => MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '小火花',
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: AppSettings.instance.themeMode,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(AppSettings.instance.fontScale),
        ),
        child: child!,
      ),
      home: _showAccount
          ? AccountAccessPage(onComplete: _completeAccount)
          : _showOnboarding
          ? OnboardingPage(onComplete: _completeOnboarding)
          : const HomePage(),
    ),
  );
}
