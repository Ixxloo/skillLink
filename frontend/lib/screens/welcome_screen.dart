import 'package:flutter/material.dart';
import 'package:flutterproject/screens/auth_screen.dart';
import 'package:flutterproject/screens/main_shell.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/theme/app_colors.dart';

class WelcomeScreen extends StatelessWidget {
  final AppStore store;

  const WelcomeScreen({super.key, required this.store});

  void _openAuth(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (authContext) => AuthScreen(
          store: store,
          onSuccess: () {
            Navigator.pushReplacement(
              authContext,
              MaterialPageRoute(
                builder: (_) => MainShell(store: store),
              ),
            );
          },
        ),
      ),
    );
  }

  void _enterApp(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => MainShell(store: store),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('SkillLink'),
        backgroundColor: AppColors.header,
        foregroundColor: AppColors.onHeader,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.handshake,
              size: 72,
              color: AppColors.accent,
            ),
            SizedBox(height: 16),
            Text(
              'Welcome to SkillLink',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Swap skills, post tasks, and collaborate easily.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.text.withValues(alpha: 0.75),
              ),
            ),
            SizedBox(height: 28),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => _openAuth(context),
              child: Text('Log in / Sign up'),
            ),
            SizedBox(height: 10),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(color: AppColors.primary),
                padding: EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => _enterApp(context),
              child: Text('Explore as Guest'),
            ),
          ],
        ),
      ),
    );
  }
}