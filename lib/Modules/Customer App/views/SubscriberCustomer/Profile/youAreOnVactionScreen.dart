import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../widget/containerWidget.dart';
class YouAreOnVacationScreen extends StatelessWidget {
  const YouAreOnVacationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteFFFF,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Center(
              child: Container(
                height: height/4,
                width: width/1.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20)
                ),
                
                child: Image.asset("assets/images/onvacation.png",fit: BoxFit.fill,),
              ),
            ),
            Text_Widget(text: "You are on vacation.", fontSize: 16,fontweight: FontWeight.w600,color: black1111,),
            Text_Widget(text: "You are still on leave. Click the Deactivate \nbutton to cancel the leave.", fontSize: 14,fontweight: FontWeight.w400,color: black1111, textAlign: TextAlign.center,),

          ],
        ),
        bottomNavigationBar: BottomAppBar(
          color: whiteFFFF,
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Cancel Button
                Expanded(
                  child: RoundedWhiteButton(
                    width: MediaQuery.of(context).size.width / 2.4,
                    text: "Cancel",
                  ),
                ),
                SizedBox(width: 10), // Add space between buttons
                // Submit Button
                Expanded(
                  child: RoundedBlueButton(
                    width: MediaQuery.of(context).size.width / 2.1,
                    text: "Submit",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
