import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StocktransferApprovedStoreweb extends StatelessWidget {
  const StocktransferApprovedStoreweb({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  SingleChildScrollView(
      child: Column(
        children: [
          sizedBoxHT15,
          Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Color(0x14000000), // Equivalent to #00000014 in Flutter
                  blurRadius: 6.0, // Similar to the blur-radius
                  spreadRadius: 0.0, // Similar to spread-radius
                  offset: Offset(0, 0), // X and Y offset
                ),
              ],
                borderRadius: BorderRadius.circular(12)
            ),
            child: Column(
                children: [

                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: width/1.2,
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.symmetric(horizontal: 5,),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child:const HorizontalCalendar(

                        ) ,
                      ),
                      Column(
                        children: [
                          Consumer<MainProvider>(
                              builder: (context,value,child) {
                                return ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  onPressed: () {
                                    value.selectCusFromDate(context);
                                  },
                                  child: Container(
                                    width: width/8.5,
                                    height: height/17,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: greyEBEB),
                                    ),
                                    child: Row(
                                      children:  [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/60),
                                        ),
                                        Text_Widget(text: "From Date", fontSize: width/100,fontweight: FontWeight.w500,color: grey5454,)
                                      ],
                                    ),
                                  ),
                                );
                              }
                          ),
                          sizedBoxHT8,
                          Consumer<MainProvider>(
                              builder: (context,value,child) {
                                return ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  onPressed: () {
                                    value.selectCusToDate(context);
                                  },
                                  child: Container(
                                    width: width/8.5,
                                    height: height/17,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: greyEBEB),
                                    ),
                                    child: Row(
                                      children:  [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/60),
                                        ),
                                        Text_Widget(text: "To Date", fontSize: width/100,fontweight: FontWeight.w500,color: grey5454,)
                                      ],
                                    ),
                                  ),
                                );
                              }
                          ),
                        ],
                      ),

                    ],
                  ),
                  sizedBoxHT15,
                  GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 14,
                      crossAxisCount: 2,
                      mainAxisSpacing: 100,
                    ),
                    physics: const NeverScrollableScrollPhysics(), // Prevent GridView scrolling
                    itemCount: 2,
                    shrinkWrap: true, // Prevents GridView from expanding infinitely
                    itemBuilder: (BuildContext context, int index) {
                      return Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: 'Route : ',
                                          fontSize: font16,
                                          fontweight: wt500,
                                        ),
                                        Text_Widget(
                                          text: '121',
                                          fontSize: font16,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                    Text_Widget(
                                      text: '08/12/2024',
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: 'Pending',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: red30000,
                                  ),
                                  Text_Widget(
                                    text: '10:00 AM',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () {
                              callNext(TransferStatusStoreweb(), context);
                            },
                            child: StockTransferContainer_web(
                              title: 'Loaded',
                              filledCount: 10,
                              emptyCount: 20,
                              backgroundColor: greenFFBA,
                              items: [
                                {'label': 'Cooler', 'count': '3'},
                                {'label': 'Dispenser', 'count': '4'},
                                {'label': 'Bottle Rak', 'count': '4'},
                                {'label': '330 ml Bottle', 'count': '100'},
                              ],
                              icon: CupertinoIcons.arrow_up_circle_fill,
                              color: greenA140,
                            ),
                          ),
                          const StockTransferContainer_web(
                            title: 'Unloaded',
                            filledCount: 10,
                            emptyCount: 20,
                            backgroundColor: redFD0CA,
                            items: [
                              {'label': 'Cooler', 'count': '3'},
                              {'label': 'Dispenser', 'count': '4'},
                              {'label': 'Bottle Rak', 'count': '4'},
                              {'label': '330 ml Bottle', 'count': '100'},
                            ],
                            icon: CupertinoIcons.arrow_down_circle_fill,
                          ),
                        ],
                      );
                    },
                  ),




                ],
              ),
          ),
        ],
      ),
    );
  }
}
