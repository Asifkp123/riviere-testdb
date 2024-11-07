import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReport_creditReportScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReport_dashboardScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReports_salesReportScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/containerButton_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';

class SalesReportScreen extends StatelessWidget {
  const SalesReportScreen({super.key});
  @override
  Widget build(BuildContext context) {

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;


    return Scaffold(
      backgroundColor: whiteF7F7,
      body:
      SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 10),
              child: Consumer<MainProvider>(
                  builder: (context,value,child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ContainerButton_Widget(label:  'Dashboard',
                            fontweight: wt400,
                            fontSize: font14,
                            borderRadius:8,
                            height:40 ,
                            width: width/3.45,
                            backgroundColor: value.currentItem=='Dashboard'?blue3F9D:whiteFFFF,
                            labelColor:  value.currentItem=='Dashboard'?whiteFFFF:grey5454  ,
                            onPressed: (){
                              value.updateString('Dashboard');
                            }),

                        ContainerButton_Widget(label:  'Sales Reports',
                            fontweight: wt400,
                            fontSize: font14,
                            borderRadius:8,
                            height:40 ,
                            width: width/3.45,
                            backgroundColor: value.currentItem=='Sales Reports'?blue3F9D:whiteFFFF,
                            labelColor:  value.currentItem=='Sales Reports'?whiteFFFF:grey5454  ,
                            onPressed: (){
                              value.updateString('Sales Reports');
                            }),
                        ContainerButton_Widget(label:  'Credit Report',
                            fontweight: wt400,
                            fontSize: font14,
                            borderRadius:8,
                            height:40 ,
                            width: width/3.45,
                            backgroundColor: value.currentItem=='Credit Report'?blue3F9D:whiteFFFF,
                            labelColor:  value.currentItem=='Credit Report'?whiteFFFF:grey5454  ,
                            onPressed: (){
                              value.updateString('Credit Report');
                            }),

                      ],
                    );

                  }
              ),
            ),

            const Consumer<MainProvider>(
                builder: (context,value,child) {
                  return value.currentItem=='Dashboard'?
                  salesReport_dashboardScreen():value.currentItem=='Sales Reports'?
                  salesReports_salesReportScreen():
                  salesReport_creditReportScreen();

                }
            ),
          ],
        ),
      ),
    );
  }
}
