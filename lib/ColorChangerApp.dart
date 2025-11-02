import 'package:color_changer/ChangeColor.dart';
import 'package:flutter/material.dart';

class ColorChangerApp extends StatelessWidget {
  const ColorChangerApp({super.key});

  Widget build(BuildContext context) {
    return MaterialApp(home: Scaffold(body: ChangeColor()));
  }
}
