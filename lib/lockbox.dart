import 'package:flutter/material.dart';

class Lockbox extends StatelessWidget {
  const Lockbox({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lockbox',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Text('Welcome to Lockbox!'),
    );
  }
}
