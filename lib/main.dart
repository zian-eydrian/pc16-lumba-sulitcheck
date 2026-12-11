import 'package:flutter/material.dart';

import 'data/storage_service.dart';
import 'screens/loading_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await StorageService.loadData();

  runApp(const SulitCheckApp());
}

class SulitCheckApp extends StatelessWidget {
  const SulitCheckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SulitCheck',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const LoadingScreen(),
    );
  }
}
