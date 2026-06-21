import 'package:flutter/cupertino.dart';

import 'screens/login_screen.dart';

void main() {
  runApp(const GestorCupertinoApp());
}

class GestorCupertinoApp extends StatelessWidget {
  const GestorCupertinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'GestorApp Cupertino',
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: CupertinoColors.activeBlue,
        scaffoldBackgroundColor: Color(0xFF101828),
        textTheme: CupertinoTextThemeData(
          primaryColor: CupertinoColors.white,
        ),
      ),
      home: LoginScreen(),
    );
  }
}
