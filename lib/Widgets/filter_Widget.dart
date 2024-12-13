import 'package:flutter/material.dart';

import '../Constants/myColors.dart';

class Filter_Widget extends StatelessWidget {

  final VoidCallback onPressed;
  final Color? iconColor;

  const Filter_Widget({super.key,
  required this.onPressed,
  this.iconColor});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height:height/18.7,
      width: width/7.7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color:whiteFFFF,
      ),
      child:
      IconButton(
        icon: Image.asset('assets/icons/filter.png',height: 12,
        color: iconColor,),
        onPressed: onPressed,
      ),
    );
  }
}
class Filter_WidgetLarge extends StatelessWidget {

  final VoidCallback onPressed;
  final Color? iconColor;

  const Filter_WidgetLarge({super.key,
  required this.onPressed,
  this.iconColor});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height:height/15.9,
      width: width/7.7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color:whiteFFFF,
      ),
      child:
      IconButton(
        icon: Image.asset('assets/icons/filter.png',height: 12,
        color: iconColor,),
        onPressed: onPressed,
      ),
    );
  }
}
