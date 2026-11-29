import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/customer/customer_login_screen.dart';

void main() {
  runApp(const BoxFactoryApp());
}

class BoxFactoryApp extends StatelessWidget {
  const BoxFactoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Box Factory',
      theme: AppTheme.lightTheme,
      home: const CustomerLoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
