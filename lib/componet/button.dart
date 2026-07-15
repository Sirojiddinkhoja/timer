import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:timer/config/colors.dart';

class ArrowButton extends StatelessWidget {
  final VoidCallback? increment;
  final VoidCallback? decrement;
  final int digit;
  const ArrowButton({super.key, required this.digit, this.increment, this.decrement,});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(onPressed: increment,
          icon: Icon(CupertinoIcons.chevron_up,size: 40,color: AppColors.primary,fontWeight: FontWeight.w900,),),
        Text("$digit",style: TextStyle(fontSize: 100,fontWeight: FontWeight.w500),),
        IconButton(onPressed: decrement,
          icon: Icon(CupertinoIcons.chevron_down,size: 40,color: AppColors.primary,fontWeight: FontWeight.w900,),),
      ],
    );
  }
}
