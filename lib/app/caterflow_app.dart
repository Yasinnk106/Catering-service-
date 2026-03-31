import 'package:caterflow_app/app/theme/app_theme.dart';
import 'package:caterflow_app/features/auth/application/session_controller.dart';
import 'package:caterflow_app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:caterflow_app/features/catering/presentation/catering_shell.dart';
import 'package:flutter/material.dart';

class CaterflowApp extends StatefulWidget {
  const CaterflowApp({super.key});

  @override
  State<CaterflowApp> createState() => _CaterflowAppState();
}

class _CaterflowAppState extends State<CaterflowApp> {
  final SessionController _sessionController = SessionController();

  @override
  void dispose() {
    _sessionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CaterFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: AnimatedBuilder(
        animation: _sessionController,
        builder: (context, _) {
          if (_sessionController.isAuthenticated) {
            return CateringShell(
              displayName: _sessionController.displayName,
              email: _sessionController.email,
              onSignOut: _sessionController.signOut,
            );
          }

          return SignInScreen(sessionController: _sessionController);
        },
      ),
    );
  }
}
