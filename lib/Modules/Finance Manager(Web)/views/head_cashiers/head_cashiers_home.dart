import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class HeadCashiersHome extends StatelessWidget {
  const HeadCashiersHome({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(text:"Head Cashiers", fontSize: 24,fontweight: FontWeight.w500,),
              sizedBoxHT20,
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 4,
                  crossAxisSpacing: 8,
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                ),
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 8,vertical: 10),
                    decoration: BoxDecoration(
                      color:whiteFFFF,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 13.5,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    ),
                    child: Row(
                      children: [
                        Image.asset("assets/images/ariffkhanimage.png",scale: 2,),
                        sizedBoxWT8,
                        Row(
                          children: [
                            Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(text: "Ariff Muhammed Khan", fontSize: 14,fontweight: FontWeight.w500,color: Colors.black,),
                                sizedBoxHT5,
                                Text_Widget(text: "EMP ID : 1256", fontSize: 14,fontweight: FontWeight.w400,color: grey5454),
                                sizedBoxHT5,
                                Text_Widget(text: "Attended", fontSize: 14,fontweight: FontWeight.w400,color: grey5454),
                                sizedBoxHT8,
                                Text_Widget(text: "Today Closed Amount", fontSize: 14,fontweight: FontWeight.w400,color: grey5454),
                              ],
                            ),
                            CircleAvatar(
                              backgroundColor: blue8ED0,
                              radius: 17,
                              child: Icon(Icons.more_vert,color: Colors.white,),
                            )
                          ],
                        ),
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
