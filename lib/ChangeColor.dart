import 'dart:math';
import 'package:flutter/material.dart';

class ChangeColor extends StatefulWidget {
  const ChangeColor({super.key});
  State<ChangeColor> createState() => _ChangeColorState();
}

class _ChangeColorState extends State<ChangeColor> {
  int gradIndex = 0;

  final List<String> directions = [
    'Vertical',
    'Horizontal',
    'Left-Right',
    'Right-Left',
  ];

  LinearGradient getGradient() {
    switch (gradIndex) {
      case 0:
        return LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [initialColor, Colors.white, initialColor],
          stops: [0.0, 0.5, 1.0],
        );
      case 1: // Horizontal (Center Left to Center Right)
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [initialColor, Colors.white, initialColor],
          stops: [0.0, 0.5, 1.0],
        );
      case 2: // Left to Right
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [initialColor, Colors.white, initialColor],
          stops: [0.0, 0.5, 1.0],
        );
      case 3: // Right to Left
        return LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [initialColor, Colors.white, initialColor],
          stops: [0.0, 0.5, 1.0],
        );
      default:
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [initialColor, Colors.white, initialColor],
          stops: [0.0, 0.5, 1.0],
        );
    }
  }

  void changeGradientDirection() {
    setState(() {
      gradIndex = (gradIndex + 1) % 4;
    });
  }

  Color initialColor = Color.fromARGB(255, 69, 100, 41);

  void changeColor() {
    setState(() {
      initialColor = Color.fromARGB(
        255,
        Random().nextInt(256),
        Random().nextInt(256),
        Random().nextInt(256),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: getGradient()),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(
              onPressed: changeColor,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white, width: 2),
                foregroundColor: Colors.white,
              ),
              child: Text('Change Color'),
            ),
            SizedBox(height: 8),
            Text(
              'Red: ${initialColor.red} Green: ${initialColor.green} Blue: ${initialColor.blue}',
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            SizedBox(height: 40),
            OutlinedButton(
              onPressed: changeGradientDirection,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white, width: 2),
                foregroundColor: Colors.white,
              ),
              child: Text('Change Direction'),
            ),
            SizedBox(height: 8),
            Text(
              'Direction: ${directions[gradIndex]}',
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
