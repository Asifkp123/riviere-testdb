import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';


// class fileed_emptyGallonBottles_Widget extends StatelessWidget {
//   final Color backgroundColor;
//   final String data1;
//   final String data2;
//   final String? text;
//
//   fileed_emptyGallonBottles_Widget({
//     super.key,
//     required this.backgroundColor,
//     required this.data1,
//     required this.data2,
//     this.text,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//
//     var displayText = text ?? 'Filled Five Gallon Bottle';
//
//     return Container(
//       height: height / 11,
//       width: width / 1.1,
//       margin: EdgeInsets.only(top: 5, left: 16, right: 16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         color: backgroundColor,
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           Row(
//             children: [
//               Image.asset("assets/icons/$data2"),
//               sizedBoxWT10,
//               Text_Widget(
//                 text: displayText,
//                 fontSize: font16,
//                 fontweight: wt600,
//                 color: black1111,
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 12,
//                 backgroundColor: black1111,
//                 child: Center(child: Icon(Icons.remove, color: whiteFFFF)),
//               ),
//               sizedBoxWT10,
//               Text_Widget(
//                 text: data1,
//                 fontSize: font22,
//                 fontweight: wt500,
//                 color: black1111,
//               ),
//               sizedBoxWT10,
//               CircleAvatar(
//                 radius: 12,
//                 backgroundColor: black1111,
//                 child: Center(child: Icon(Icons.add, color: whiteFFFF)),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class FileedEmptyGallonBottlesWidget_From extends StatelessWidget {
  final Color backgroundColor;
  final String data2;
  final String? text;
  final ValueNotifier<int>? counterNotifier;
  final void Function()? onIncrement;
  final void Function()? onDecrement;

  const FileedEmptyGallonBottlesWidget_From({
    Key? key,
    required this.backgroundColor,
    required this.data2,
    this.text,
    this.counterNotifier,
    this.onIncrement,
    this.onDecrement,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    var displayText = text ?? 'Filled Five Gallon Bottle';

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 25),
      width: width / 1.1,
      margin: const EdgeInsets.only(top: 5, left: 16, right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Icon and label
          Row(
            children: [
              Image.asset(data2,scale: 4,),
              const SizedBox(width: 10),
              Text(
                displayText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111111), // black1111
                ),
              ),
            ],
          ),
          // Counter controls
          Row(
            children: [
              // Decrement button
              GestureDetector(
                onTap: onDecrement,
                child: const CircleAvatar(
                  radius: 12,
                  backgroundColor: Color(0xFF111111), // black1111
                  child: Icon(Icons.remove, color: Colors.white),
                ),
              ),
              const SizedBox(width: 10),
              // Counter value
              counterNotifier != null
                  ? ValueListenableBuilder<int>(
                valueListenable: counterNotifier!,
                builder: (context, value, child) {
                  return Text(
                    '$value',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF111111), // black1111
                    ),
                  );
                },
              )
                  : const Text(
                '0',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF111111), // black1111
                ),
              ),
              const SizedBox(width: 10),
              // Increment button
              GestureDetector(
                onTap: onIncrement,
                child: const CircleAvatar(
                  radius: 12,
                  backgroundColor: Color(0xFF111111), // black1111
                  child: Icon(Icons.add, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class FileedEmptyGallonBottlesWidget_To extends StatelessWidget {
  final Color backgroundColor;
  final String data2;
  final String? text;
  final ValueNotifier<int>? counterNotifier;
  final void Function()? onIncrement;
  final void Function()? onDecrement;

  const FileedEmptyGallonBottlesWidget_To({
    Key? key,
    required this.backgroundColor,
    required this.data2,
    this.text,
    this.counterNotifier,
    this.onIncrement,
    this.onDecrement,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    var displayText = text ?? 'Filled Five Gallon Bottle';

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 25),
      width: width / 1.1,
      margin: const EdgeInsets.only(top: 5, left: 16, right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Icon and label
          Row(
            children: [
              Image.asset(data2,scale: 4,),
              const SizedBox(width: 10),
              Text(
                displayText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111111), // black1111
                ),
              ),
            ],
          ),
          // Counter controls
          Row(
            children: [
              // Decrement button
              GestureDetector(
                onTap: onDecrement,
                child: const CircleAvatar(
                  radius: 12,
                  backgroundColor: Color(0xFF111111), // black1111
                  child: Icon(Icons.remove, color: Colors.white),
                ),
              ),
              const SizedBox(width: 10),
              // Counter value
              counterNotifier != null
                  ? ValueListenableBuilder<int>(
                valueListenable: counterNotifier!,
                builder: (context, value, child) {
                  return Text(
                    '$value',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF111111), // black1111
                    ),
                  );
                },
              )
                  : const Text(
                '0',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF111111), // black1111
                ),
              ),
              const SizedBox(width: 10),
              // Increment button
              GestureDetector(
                onTap: onIncrement,
                child: const CircleAvatar(
                  radius: 12,
                  backgroundColor: Color(0xFF111111), // black1111
                  child: Icon(Icons.add, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
