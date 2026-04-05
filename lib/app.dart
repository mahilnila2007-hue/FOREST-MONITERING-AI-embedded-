import 'package:flutter/material.dart';

import 'screens/auth/auth_gate.dart';
import 'theme/app_theme.dart';

class AgroSprayAppRoot extends StatelessWidget {
  const AgroSprayAppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AGROSPRAY AI',
      theme: AppTheme.lightTheme,
      home: const AuthGate(),
    );
  }
}
