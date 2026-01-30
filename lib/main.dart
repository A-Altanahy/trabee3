import 'package:flutter/material.dart';
import 'screens/settings_screen.dart';

import 'package:window_manager/window_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();

  WindowOptions windowOptions = const WindowOptions(
    size: Size(1280, 720),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.normal,
  );

  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });

  runApp(const CrossClickGame());
}

class CrossClickGame extends StatelessWidget {
  const CrossClickGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ترابيع',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: const Color(0xFF1a1a2e),
        fontFamily: 'Roboto',
      ),
      home: const SettingsScreen(),
    );
  }
}
