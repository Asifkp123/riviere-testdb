import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/reportSalesReport_Screen.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'allCustomers_Screen.dart';
import 'customerNotReachable_Screen.dart';
import 'customerRefused_Screen.dart';

class Customers_Screen extends StatelessWidget {
  const Customers_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,

      appBar:

      AppBar(
        backgroundColor:whiteFFFF,
        toolbarHeight:height/12.7 ,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
            child: Text_Widget(text: "Customers",
              fontSize:font16,
              fontweight: wt500,)
        ),
      ),
      body:
      SingleChildScrollView(
        child: Column(
          children: [
            Consumer<MainProvider>(
                builder: (context,value,child) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Container(
                      height:height/16.86 ,
                      width: width/1.06,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(16),),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconTextButton_Widget(onPressed: (){
                                value.updateString('Customers');
                              },
                               image: 'assets/icons/customers_Icon.png',
                                scale: 3,
                              label: 'Customers',
                                iconColor:value.currentItem=='Customers'?whiteFFFF:blue3F9D ,

                              borderRadius: 8,
                                backgroundColor: value.currentItem=='Customers'?blue3F9D:greyF4F5,
                                labelColor: value.currentItem=='Customers'?whiteFFFF:blue3F9D ,
                              width:width/3.3,
                              height: height/28.1,),
                              sizedBoxWT10,
                              IconTextButton_Widget(onPressed: (){
                                value.updateString('Customer Refused');
                              },
                                image: 'assets/icons/refused_Icon.png',
                                scale: 1.8,
                                iconColor:value.currentItem=='Customer Refused'?whiteFFFF:blue3F9D  ,
                                label: 'Customer Refused',
                                borderRadius: 8,
                                backgroundColor: value.currentItem=='Customer Refused'?blue3F9D:greyF4F5,
                                labelColor: value.currentItem=='Customer Refused'?whiteFFFF:blue3F9D ,
                                width:width/2.3 ,
                                height: height/28.1,),
                              sizedBoxWT10,
                              IconTextButton_Widget(onPressed: (){
                                value.updateString('Customer Not Reachable');
                              },
                                image: 'assets/icons/notRefused_Icon.png',
                                iconColor:value.currentItem=='Customer Not Reachable'?whiteFFFF:blue3F9D  ,
                                label: 'Customer Not Reachable',
                                scale: 1.8,
                                borderRadius: 8,
                                backgroundColor: value.currentItem=='Customer Not Reachable'?blue3F9D:greyF4F5,
                                labelColor: value.currentItem=='Customer Not Reachable'?whiteFFFF:blue3F9D  ,
                                width:width/1.8,
                                height: height/28.1,),


                            ],
                          ),
                      ),
                    ),
                  );

                }
            ),

            Consumer<MainProvider>(
                builder: (context,value,child) {
                  return value.currentItem=='Customers'?
                  AllCustomers_Screen():value.currentItem=='Customer Refused'?
                  CustomerRefused_Screen():CustomerNotReacheble_Screen();

                }
            ),
          ],
        ),
      ),
    );
  }
}
