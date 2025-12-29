import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Constants/myColors.dart';
class RoundedBlueButton extends StatelessWidget {
  final double width;
  final String text;
  final VoidCallback? onPressed;

  const RoundedBlueButton({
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
          child:
          Text_Widget(text:
            text,color: whiteFFFF,
            // fontSize: 16,
            fontSize: MediaQuery.of(context).size.width /27,
            fontweight: FontWeight.w600,textAlign: TextAlign.center,),

        ),
      ),
    );
  }
}

class RoundedBlueButtonWithLoader extends StatelessWidget {
  final double width;
  final String text;
  final VoidCallback? onPressed;
  bool isLoaderOn;

   RoundedBlueButtonWithLoader({
    Key? key,
    required this.width,
    required this.text,
    this.onPressed,
    required this. isLoaderOn,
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
          child:
          isLoaderOn?CircularProgressIndicator(color: clFFFFFF,):Text_Widget(text:
            text,color: whiteFFFF,
            // fontSize: 16,
            fontSize: MediaQuery.of(context).size.width /27,
            fontweight: FontWeight.w600,textAlign: TextAlign.center,),

        ),
      ),
    );
  }
}

class RoundedWhiteButton extends StatelessWidget {
  final double width;
  final String text;
  final VoidCallback? onPressed; // Optional onPressed callback for functionality

  const RoundedWhiteButton({
    super.key,
    required this.width,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed, // Handle button press if onPressed is provided
      child: Container(
        height: MediaQuery.of(context).size.height / 15, // Fixed height
        width: width, // Customizable width
        padding: const EdgeInsets.symmetric(horizontal: 30), // Inner padding
        decoration: BoxDecoration(
          color: whiteFFFF, // White background
          borderRadius: BorderRadius.circular(50), // Rounded corners
          border: Border.all(color: whiteFAFA, width: 2), // White border
            boxShadow: [
                //   BoxShadow(
                //     color: whiteEBEB,
                //     blurRadius: 4,
                //     offset: const Offset(0, 2),
                //   ),
                BoxShadow(
                  color: whiteEBEB,
                  blurRadius: 6,
                  spreadRadius: -0.25,
                  offset: const Offset(0, 4),
                ),
              ],
        ),
        child: Center(
          child: Text_Widget( // Assuming Text_Widget is defined elsewhere
            text: text,
            color: blue2C3F, // Blue text color
            fontSize: MediaQuery.of(context).size.width /27,
            fontweight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

