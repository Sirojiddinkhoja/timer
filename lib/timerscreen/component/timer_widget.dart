import 'package:flutter/material.dart';
import 'package:timer/config/colors.dart';

import '../../componet/button.dart';

class TimerWidget extends StatelessWidget {
  final bool isSetup;
  final bool isRunning;

  final int tenMinutes;
  final int unitMinutes;
  final int tenSeconds;
  final int unitSeconds;

  final VoidCallback incrementTenMinutes;
  final VoidCallback decrementTenMinutes;
  final VoidCallback incrementUnitMinutes;
  final VoidCallback decrementUnitMinutes;
  final VoidCallback incrementTenSeconds;
  final VoidCallback decrementTenSeconds;
  final VoidCallback incrementUnitSeconds;
  final VoidCallback decrementUnitSeconds;

  final VoidCallback startPause;
  final VoidCallback reset;

  const TimerWidget({
    super.key,
    required this.isSetup,
    required this.isRunning,
    required this.tenMinutes,
    required this.unitMinutes,
    required this.tenSeconds,
    required this.unitSeconds,
    required this.incrementTenMinutes,
    required this.decrementTenMinutes,
    required this.incrementUnitMinutes,
    required this.decrementUnitMinutes,
    required this.incrementTenSeconds,
    required this.decrementTenSeconds,
    required this.incrementUnitSeconds,
    required this.decrementUnitSeconds,
    required this.startPause,
    required this.reset,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSetup) ...[
              ArrowButton(
                increment: incrementTenMinutes,
                decrement: decrementTenMinutes,
                digit: tenMinutes,
              ),
              ArrowButton(
                increment: incrementUnitMinutes,
                decrement: decrementUnitMinutes,
                digit: unitMinutes,
              ),
              Text(
                ":",
                style: TextStyle(fontSize: 100, fontWeight: FontWeight.w600),
              ),
              ArrowButton(
                increment: incrementTenSeconds,
                decrement: decrementTenSeconds,
                digit: tenSeconds,
              ),
              ArrowButton(
                increment: incrementUnitSeconds,
                decrement: decrementUnitSeconds,
                digit: unitSeconds,
              ),
            ] else
              Text(
                "$tenMinutes$unitMinutes:$tenSeconds$unitSeconds",
                style: TextStyle(fontSize: 100, fontWeight: FontWeight.w500),
              ),
          ],
        ),
        SizedBox(height: 30),
        IconButton(
          onPressed: startPause,
          onLongPress: reset,
          icon: Icon(
            isRunning ? Icons.pause : Icons.play_arrow,
            size: 50,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
