import 'package:flutter/material.dart';
import 'package:flutterproject/screens/welcome_screen.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/theme/app_colors.dart';

void main() {
  runApp(const SkillLinkApp());
}

class SkillLinkApp extends StatefulWidget {
  const SkillLinkApp({super.key});

  @override
  State<SkillLinkApp> createState() => _SkillLinkAppState();
}

class _SkillLinkAppState extends State<SkillLinkApp> {
  late final AppStore _store;

  @override
  void initState() {
    super.initState();
    _store = AppStore();
  }

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  ThemeData _buildTheme(Brightness brightness) {
    return ThemeData(
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.indigo,
        brightness: brightness,
      ),
      scaffoldBackgroundColor: AppColors.background,
      useMaterial3: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _store,
      builder: (context, _) {
        AppColors.applyMode(isDark: _store.isDarkMode);

        return MaterialApp(
          title: 'SkillLink',
          debugShowCheckedModeBanner: false,
          theme: _buildTheme(Brightness.light),
          darkTheme: _buildTheme(Brightness.dark),
          themeMode: _store.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: WelcomeScreen(store: _store),
        );
      },
    );
  }
}
