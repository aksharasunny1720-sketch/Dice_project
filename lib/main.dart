import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blue,
        appBar: AppBar(
          backgroundColor: Colors.pink.shade900,
          title: const Center(
            child: Text(
              'Lets Roll... 👻',
              style: TextStyle(
                fontSize: 25,
                color: Colors.white,
              ),
            ),
          ),
        ),
        body: const Roll(),
      ),
    );
  }
}

class Roll extends StatefulWidget {
  const Roll({super.key});

  @override
  State<Roll> createState() => _RollState();
}

class _RollState extends State<Roll> {
  int diceNumber = 1;

  void rollDice() {
    setState(() {
      diceNumber = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: rollDice,
        child: Image.asset(
          'images/dice$diceNumber.png',
          height: 150,
          width: 150,
        ),
      ),
    );
  }
}


