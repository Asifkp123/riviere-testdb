import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class RouteBottleStoreweb extends StatelessWidget {
  const RouteBottleStoreweb({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    border: Border.all(color: greyEBEB)
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: (){
                        back(context);
                      },
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x14000000), // Equivalent to #00000014 (8% opacity)
                                offset: Offset(0, 0), // No offset
                                blurRadius: 16, // Blur radius
                                spreadRadius: 0, // Spread radius
                              ),
                            ],
                            border: Border.all(color: greyEBEB)
                        ),
                        child: Row(mainAxisAlignment:MainAxisAlignment.center,
                          children: [
                            Icon(Icons.chevron_left,),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: width/50,),
                    Text_Widget(
                      text: "Route",
                      fontSize: 18,
                      fontweight: FontWeight.w500,
                      color: black1111,
                    ),
        
        
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: width/80,vertical: width/80),
                height: height,
                width: width,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  border: Border.all(color: greyEBEB),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                        width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: greyF4F4
                        ),
                        child: Text_Widget(
                          text: "Route - 105",
                          fontSize: 18,
                          fontweight: FontWeight.w500,
                          color: black1111,
                        ),
                      ),
                      sizedBoxHT15,


        
        
                    ],
                  ),
                ),
              )
        
        
            ],
          ),
        ),
      ),
    );
  }
}
