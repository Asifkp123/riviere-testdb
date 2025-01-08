import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';  // Make sure this widget exists

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text_Widget(text: "Profile", fontSize: 18,fontweight: FontWeight.w500),
        centerTitle: true,
        backgroundColor: greyF9F9,
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
        elevation: 0,
      ),
      body: Column(
        children: [
          sizedBoxHT15,
          Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: whiteF5F5,
              child: Image.asset("assets/icons/person.png",color: black1111,),
            ),
          ),
          Text_Widget(text: "Guest", fontSize: 16,fontweight: FontWeight.w600,color: black1111,),
          Card(
            shape: Border.all(),
            color: whiteFFFF,
            child: ListTile(
              title: Text_Widget(text: "Customer Support", fontSize: 14,fontweight: FontWeight.w500,),
              subtitle: Text_Widget(text: "Tap to any kind of customer support", fontSize: 11,fontweight: FontWeight.w300,color: black1111,),
            ),
          )
        ],
      ),
    );
  }
}
