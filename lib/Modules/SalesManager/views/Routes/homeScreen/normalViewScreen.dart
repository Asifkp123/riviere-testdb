import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
Widget normalViewScreen(){
  return Column(
    children: [
     Container(
       decoration: BoxDecoration(
         color: whiteFFFF,
         borderRadius: BorderRadius.circular(12),
       ),
       child: Column(
         children: [
           Row(
             children: [
               CircleAvatar(
                 radius: 25,
                 backgroundColor: Color(0x26008ED0),
                 child: Image.asset('assets/icons/route-03New.png'),
               )
             ],
           )
         ],
       ),
     )
    ],
  );
}
