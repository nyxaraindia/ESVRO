
import 'package:flutter/material.dart';

class EsvroApp extends StatelessWidget {
  const EsvroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ESVRO Snap',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080E1B),
        primaryColor: const Color(0xFF078BFA),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF078BFA),
          secondary: Color(0xFF00D7C9),
          surface: Color(0xFF111D30),
        ),
        useMaterial3: true,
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
