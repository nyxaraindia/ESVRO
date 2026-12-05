import 'package:flutter/material.dart';

class EsvroSnapApp extends StatelessWidget {
  const EsvroSnapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ESVRO Snap',

      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,

        scaffoldBackgroundColor: const Color(0xFF080E1B),

        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF078BFA),
          secondary: Color(0xFF00D7C9),
          surface: Color(0xFF111D30),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF080E1B),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),

      home: const Scaffold(
        body: Center(
          child: Text(
            'ESVRO SNAP',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00D7C9),
              letterSpacing: 3,
            ),
          ),
        ),
      ),
    );
  }
}
