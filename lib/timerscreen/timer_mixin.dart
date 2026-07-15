import 'dart:async';

import 'package:flutter/material.dart';
import 'package:timer/config/enums.dart';
import 'timer_screen.dart';

mixin TimerMixin on State<TimerScreen> {
  Timer? _timer;
  TimerStatus status = TimerStatus.setup;
  static const int _maxMinutes = 60;
  static const int _maxSeconds=_maxMinutes*60+59;
  int totalSeconds=0;

  int get minutes =>totalSeconds~/60;
  int get seconds =>totalSeconds%60;

  int get tenMinutes => minutes~/10;
  int get unitMinutes => minutes%10;
  int get tenSeconds => seconds~/10;
  int get unitSeconds => seconds%10;

  bool get isRunning => status == TimerStatus.running;
  bool get canStart => totalSeconds>0;

  String get formatedTime {
    final strMinutes = minutes.toString().padLeft(2, '0');
    final strSeconds = seconds.toString().padLeft(2, '0');
    return "$strMinutes:$strSeconds";
  }

  void _adjust(int tempSeconds){
    setState(() {
      totalSeconds=(totalSeconds+tempSeconds).clamp(0, _maxSeconds);
    });
  }
  void incrementTenMinutes()=>_adjust(10*60);
  void decrementTenMinutes()=>_adjust(-10*60);

  void incrementUnitMinutes()=>_adjust(60);
  void decrementUnitMinutes()=>_adjust(-60);

  void incrementTenSeconds()=>_adjust(10);
  void decrementTenSeconds()=>_adjust(-10);

  void incrementUnitSeconds()=>_adjust(1);
  void decrementUnitSeconds()=>_adjust(-1);




  void _tick() {
    if (totalSeconds <= 0) {
      _finish();
      return;
    }
    setState(() {
      totalSeconds--;
    });
  }
  void _finish(){
    _timer?.cancel();
    _timer=null;
    setState(() {
      status=TimerStatus.setup;
    });
  }
  void start(){
    if(!canStart || isRunning)return;
    setState(()=>
      status=TimerStatus.running
    );
      _timer=Timer.periodic(const Duration(seconds:1), ((timer) {_tick();}));
  }
  void pause(){
    _timer?.cancel();
    _timer=null;
    setState(()=>status=TimerStatus.paused);
  }
  void reset(){
    _timer?.cancel();
    _timer=null;
    setState(() {
      status=TimerStatus.setup;
     totalSeconds=0;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
  }
}

