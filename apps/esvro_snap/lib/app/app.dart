import 'package:flutter/material.dart';

class EsvroSnapApp extends StatelessWidget {
  const EsvroSnapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ESVRO Snap',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5636D9),
        ),
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Welcome to ESVRO Snap'),
        ),
      ),
    );
  }
}
