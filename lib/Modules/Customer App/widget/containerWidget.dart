import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Constants/myColors.dart';
class RoundedButton extends StatelessWidget {
  final double width;
  final String text;
  final VoidCallback? onPressed;

  const RoundedButton({
    Key? key,
    required this.width,
    required this.text,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onPressed, // Handles button press
      child: Container(
        height: height/15,
        width: width,
        decoration: BoxDecoration(
          color: blue2C3F,
          borderRadius: BorderRadius.circular(50), // Rounded corners
        ),
        child: Center(
          child: Text_Widget(text:
            text,color: whiteFFFF,fontSize: 14,fontweight: FontWeight.w600,textAlign: TextAlign.center,),

        ),
      ),
    );
  }
}
