import 'package:flutter/material.dart';
import 'package:timer/timerscreen/timer_screen.dart';

class TimerApp extends StatelessWidget {
  const TimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:TimerScreen()
    );
  }
}
