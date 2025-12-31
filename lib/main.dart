import 'package:flutter/material.dart';
import 'dart:math';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  int decisionNum = 0;
  void showDecision(){
    setState(() {
      decisionNum = Random().nextInt(3) + 1; //0 to 2
    });
  }
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text('Aaka- The game'),
          centerTitle: true,
        ),
        body: Center(
          child: TextButton(onPressed: (){
            showDecision();
          }, child: Image.asset('images/Decision$decisionNum.png'),),
        ),
      ),
    );
  }
}
