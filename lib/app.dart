import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:lawchat_app/screens/gemini_advanced_home_screen.dart';

const String kLawChatAppName = "LawChat";

/// Тёмное приложение: светлые иконки в статус/навигационной панели + чёрный низ.
const SystemUiOverlayStyle kLawChatSystemUi = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.light,
  statusBarBrightness: Brightness.dark,
  systemNavigationBarColor: Color(0xFF000000),
  systemNavigationBarIconBrightness: Brightness.light,
  systemNavigationBarContrastEnforced: false,
);

class LawChatApp extends StatelessWidget {
  const LawChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData darkBase = ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: Colors.black,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: kLawChatSystemUi,
      ),
    );

    return MaterialApp(
      home: const GeminiAdvancedHomeScreen(),
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: darkBase,
      darkTheme: darkBase,
      builder: (context, child) {
        return CupertinoTheme(
          // value: kLawChatSystemUi,
          data: CupertinoThemeData(
            brightness: Brightness.dark,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
