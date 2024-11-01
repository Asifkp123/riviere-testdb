import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/reportDashboard_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/reportSalesReport_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class Report_Screen extends StatelessWidget {
  const Report_Screen({super.key});

  @override
  Widget build(BuildContext context) {

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;


    return Scaffold(
      backgroundColor: whiteF7F7,

      appBar: AppBar(
        backgroundColor:whiteFFFF,
        toolbarHeight:height/12.7 ,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
            child: Text_Widget(text: "Reports",
              fontSize:font16,
              fontweight: wt500,)
        ),
      ),
      body: 
      SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Consumer<MainProvider>(
                builder: (context,value,child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      PrimaryButton_Widget(text: 'Dashboard',
                          fontweight: wt400,
                          shapeBorder: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                          height:45 ,
                          width: width/2.2,
                          backgroundColor: value.currentItem=='Dashboard'?blue3F9D:whiteFFFF,
                          textColor:  value.currentItem=='Dashboard'?whiteFFFF:grey5454 ,

                          onPressed: (){
                        value.updateString('Dashboard');

                          }),

                      PrimaryButton_Widget(text: 'Sales Reports',
                          fontweight: wt400,
                          shapeBorder: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                          height:45 ,
                          width: width/2.2,
                          backgroundColor: value.currentItem=='Sales Reports'?blue3F9D:whiteFFFF,
                          textColor:  value.currentItem=='Sales Reports'?whiteFFFF:grey5454  ,

                          onPressed: (){
                            value.updateString('Sales Reports');
                          })
                    ],
                  );

                }
              ),
            ),

            Consumer<MainProvider>(
                builder: (context,value,child) {
                  return value.currentItem=='Dashboard'?
                  ReportDashboard_Screen():
                  ReportSalesReport_Screen();

                }
            ),
          ],
        ),
      ),
    );
  }
}
