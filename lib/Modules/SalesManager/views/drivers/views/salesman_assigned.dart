import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class SalesmanAssigned extends StatelessWidget {
  const SalesmanAssigned({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(title: 'Phone Orders',),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            children: [
              const SearchBar_Widget(label: "Search",textColor: grey9B9B,),
              sizedBoxHT15,
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 14,
                  ),
                  sizedBoxWT5,
                  Text_Widget(text: "Building", fontSize: 12,fontweight: FontWeight.w400,color: grey8181,),
                  sizedBoxWT8,
                  Image.asset(
                    "assets/icons/stacks.png",
                    scale: 4,
                  ),
                  sizedBoxWT5,
                  Text_Widget(text: "Floor", fontSize: 12,fontweight: FontWeight.w400,color: grey8181,),
                  sizedBoxWT8,
                  const Icon(
                    Icons.brightness_1,
                    color: green00CF,
                    size: 14,
                  ),
                  sizedBoxWT5,
                  Text_Widget(text: "New", fontSize: 12,fontweight: FontWeight.w400,color: grey8181,),
                  sizedBoxWT8,
                  Image.asset(
                    "assets/petBottles/dnd.png",
                    scale: 3.5,
                  ),
                  sizedBoxWT5,
                  Text_Widget(text: "DND", fontSize: 12,fontweight: FontWeight.w400,color: grey8181,),
        
                ],
              ),
        
        
            ],
          ),
        ),
      ),
    );
  }
}
