import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/driverAppbar_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class InventoryScreenForDriver extends StatelessWidget {
  const InventoryScreenForDriver({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: DriverAppBarWidget
        (title: 'Muhammed Naushad Para...',
          subtitle: '+971 2-8765432',
          height: height/13),

      body:
      Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<MainProvider>(
                builder: (context,value,child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.only(left: 0,top: 2),
                        height:height/17.7,
                        width: width/2.25,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color:whiteFFFF,
                        ),

                        child: LeftCalendarTextfield_Widget(
                          label: 'From Date',
                          iconColor: blue3F9D,

                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.only(left: 0,top: 2),
                        height:height/17.7,
                        width: width/2.25,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color:whiteFFFF,
                        ),

                        child: LeftCalendarTextfield_Widget(
                          label: 'To Date',
                          iconColor: blue3F9D,
                        ),
                      ),
                    ],
                  );
                }
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: whiteFFFF,
                      ),
                      child:
                      Text_Widget(text: 'All', fontSize: font12),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20,vertical:10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: whiteFFFF,
                      ),
                      child:
                      Text_Widget(text: 'Route', fontSize: font12),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20,vertical:10 ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: whiteFFFF,
                      ),
                      child:
                      Text_Widget(text: 'Warehouse', fontSize: font12),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20,vertical:10 ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: whiteFFFF,
                      ),
                      child:
                      Text_Widget(text: 'Sales Executive', fontSize: font12),
                    )
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height:height/20.4,
                    width: width/2.2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color:whiteFFFF,
                    ),
                    child: const DropDownButton_Widget(
                      items: ['Route 103','B','C'],
                      // hint:'Rainbow Water LLC' ,
                    ),
                  ),
                  Container(
                    height:height/20.4,
                    width: width/2.2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color:whiteFFFF,
                    ),
                    child: const DropDownButton_Widget(
                      items: ['Filled 5 Gallon Bottle ','B','C'],
                      // hint:'Rainbow Water LLC' ,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: IconTextButton_Widget(
                    image: 'assets/icons/search_Icon.png',
                    label: 'Search',
                    borderRadius: 8,
                    backgroundColor: blue3F9D,
                    width: width/1.1,
                    onPressed: (){}),
              ),
              Divider(
                color: whiteE6E6,
                thickness: 1,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: width/2.25,
                      padding: EdgeInsets.symmetric(horizontal: 16,vertical:8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: blueEDFF,
                      ),
                      child:
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(text: 'Opening Balance', fontSize: font10,fontweight: wt500,),
                          Text_Widget(text: '150', fontSize: font14,fontweight: wt500,),
                        ],
                      ),
                    ),
                    Container(
                      width: width/2.25,
                      padding: EdgeInsets.symmetric(horizontal: 16,vertical:8 ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: blueEDFF,
                      ),
                      child:
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(text: 'Closing Balance', fontSize: font10,fontweight: wt500,),
                          Text_Widget(text: '80', fontSize: font14,fontweight: wt500,),
                        ],
                      ),
                    )
                  ],
                ),
              ),
          
              DataTable(
                dividerThickness: 0,
                columnSpacing:53,
                border: TableBorder.all(
                  color: whiteF7F7,
          
                ),
                columns: [
                  DataColumn(label: Text_Widget(text: 'Date', fontSize: font16,fontweight: wt500,color: whiteFFFF,),),
                  DataColumn(label: Text_Widget(text: 'Time', fontSize: font16,fontweight: wt500,color: whiteFFFF,),),
                  DataColumn(label: Text_Widget(text: 'Particular', fontSize: font16,fontweight: wt500,color: whiteFFFF,),),
                ],
                rows: [
                  DataRow(cells: [
                    DataCell(Text_Widget(text: '30/09/2024',fontSize: font14,),),
                    DataCell(Text_Widget(text: '10:30 AM',fontSize: font14,)),
                    DataCell(Text_Widget(text: 'Route 102',fontSize: font14,)),
                  ]),
                  DataRow(cells: [
                    DataCell(Text_Widget(text: '30/09/2024',fontSize: font14,)),
                    DataCell(Text_Widget(text: '12:30 PM',fontSize: font14,)),
                    DataCell(Text_Widget(text: 'Route 104',fontSize: font14,)),
                  ]),
                  DataRow(cells: [
                    DataCell(Text_Widget(text: '29/09/2024',fontSize: font14,)),
                    DataCell(Text_Widget(text: '11:30 AM',fontSize: font14,)),
                    DataCell(Text_Widget(text: 'Route 156',fontSize: font14,)),
          
                  ]),
                ],
                headingRowColor:MaterialStateProperty.resolveWith(
                      (states) => blue8ED0,
                ),
                dataRowColor: MaterialStateProperty.resolveWith(
                      (states) => whiteFFFF,
                ),),
          
            ],
          ),
        ),
      ),


    );
  }
}
