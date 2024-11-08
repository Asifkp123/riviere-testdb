import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/addButton_Widget.dart';
import '../../Widgets/buttonWidgets/basicButton_Widget.dart';
import '../../Widgets/containerWidgets/homeContainer_Widget.dart';
import '../../Widgets/searchBar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'customerDetails_Screen.dart';


class PhoneOrder2Screen extends StatelessWidget {
  const PhoneOrder2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar:
      Appbar_Widget(
        title: 'Phone Orders',
        onBackPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) =>CustomerDetailsScreen()),
          );
        },
        height: height/12.7,),
      body:
      Column(
        children: [
          Container(
            height: height/18,
            width: width,
            color: whiteFFFF,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Consumer<MainProvider>(
                  builder: (context,value,child) {
                    return ListView.builder(
                        itemCount: 4,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (BuildContext context, int index) {
                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: 6),
                            padding: EdgeInsets.symmetric(horizontal: 12,vertical: 5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(23),
                              color: greyF4F5,
                            ),
                            child:
                            Text_Widget(text: '108', fontSize: font14),
                          );
                        }
                    );
                  }
              ),
            ),
          ),

          Container(
            height:height/16.86 ,
            width: width/1.03,
            margin: EdgeInsets.symmetric(vertical: 16,horizontal: 15),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(16),),
            child:
            Consumer<MainProvider>(
                builder: (context,value,child) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      BasicButton_Widget(
                          text: 'Pending',
                          text1: '10',
                          radius: 13,
                          backgroundColor: value.currentItem=='Pending'?blue3F9D:greyF3F3,
                          textColor:  value.currentItem=='Pending'?whiteFFFF:black0000,
                          onPressed: (){
                            value.updateString('Pending');

                          }),
                      BasicButton_Widget(
                          text: 'Delivered',
                          text1: '2',
                          radius: 13,
                          backgroundColor: value.currentItem=='Delivered'?blue3F9D:greyF3F3,
                          textColor:  value.currentItem=='Delivered'?whiteFFFF:black0000 ,
                          onPressed: (){
                            value.updateString('Delivered');

                          }),
                      BasicButton_Widget(
                          text:'Cancelled',text1: '2',
                          radius: 13,
                          backgroundColor: value.currentItem=='Cancelled'?blue3F9D:greyF3F3,
                          textColor:  value.currentItem=='Cancelled'?whiteFFFF:black0000 ,
                          onPressed: (){
                            value.updateString('Cancelled');

                          }),
                    ],
                  );
                }
            ),
          ),


          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: SearchBar_Widget(
              length: width/1.1,
            ),
          ),

          Expanded(
            child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return  HomeContainer_Widget(
                  );
                }
            ),
          ),

        ],
      ) ,floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
        floatingActionButton:
        Padding(
          padding: const EdgeInsets.only(bottom: 30,right: 14),
          child: AddButton_Widget(onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>EnquiryButtonTabScreen()),
            );

          },),
        ),

    );
  }
}
