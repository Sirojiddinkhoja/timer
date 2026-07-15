import 'package:flutter/material.dart';
import 'package:timer/timerscreen/component/timer_widget.dart';
import 'package:timer/timerscreen/timer_mixin.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> with TimerMixin{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: TimerWidget(isSetup: isRunning?false:true, isRunning: isRunning, tenMinutes: tenMinutes, unitMinutes: unitMinutes, tenSeconds: tenSeconds, unitSeconds: unitSeconds, incrementTenMinutes: incrementTenMinutes, decrementTenMinutes: decrementTenMinutes, incrementUnitMinutes: incrementUnitMinutes, decrementUnitMinutes: decrementUnitMinutes, incrementTenSeconds: incrementTenSeconds, decrementTenSeconds: decrementTenSeconds, incrementUnitSeconds: incrementUnitSeconds, decrementUnitSeconds: decrementUnitSeconds, startPause: isRunning?pause:start, reset: reset)));
  }
}
