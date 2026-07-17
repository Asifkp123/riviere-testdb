
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/widget/status_grid.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Branch Manager (web)/views/Accounts/DashboardScreen/widgets/statsGrids.dart';
import '../../../Driver/views/homeScreen.dart/homeScreen.dart';
class Cashier extends StatelessWidget {
  const Cashier({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Column(
        children: [
          sizedBoxHT10,
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color:whiteF4F4,
             border: Border.all(color: grey9B9B,width: .225),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: whiteFFFF,
                  radius: 13,
                  child: Center(child: Icon(Icons.arrow_back_ios_new,size: 12,)),
                ),
                sizedBoxWT15,
                Text_Widget(text: "Cashier", fontSize: font18,fontweight: FontWeight.w500,color: black1111,)
              ],
            ),
          ),
          sizedBoxHT10,
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color:whiteF4F4,
              border: Border.all(color: grey9B9B,width: .225),
            ),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/web/images/ariffkhanimage.png",
                            scale: 16,
                          ),
                          sizedBoxWT8,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text_Widget(
                                text: "Ariff Khan",
                                fontSize: 12,
                                fontweight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              const Text_Widget(
                                text: "EMP ID : 1256",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ],
                      ),
                      sizedBoxWT15,

                      Container(
                        width: width / 6.2,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: grey9B9B),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              spreadRadius: -0.25,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            prefixIcon: Icon(
                              Icons.search,
                              color: grey9B9B,
                              size: width / 70,
                            ),
                            hintText: "Search Route",
                            hintStyle: TextStyle(
                                color: grey9B9B, fontSize: width / 125),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: width / 98,
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {},
                        child: Container(
                          width: width / 10.5,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 6,
                                spreadRadius: -0.25,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Search",
                                fontSize: width / 118,
                                fontweight: wt500,
                                color: Colors.white,
                              ),
                              sizedBoxWT5,
                              Icon(
                                Icons.search,
                                color: whiteFFFF,
                                size: width / 53,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        width: width / 98,
                      ),
                      Consumer<MainProvider>(builder: (context, value, child) {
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
                            width: width / 10.5,
                            height: height / 17,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Color(0xFF9B9B9B)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 6,
                                  spreadRadius: -0.25,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: "Today  |",
                                  fontSize: width / 118,
                                  fontweight: FontWeight.w500,
                                ),
                                SizedBox(width: 8),
                                Icon(Icons.calendar_month_outlined,
                                    color: Colors.black, size: width / 70),
                              ],
                            ),
                          ),
                        );
                      }),
                      SizedBox(
                        width: width / 98,
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: whiteF7F7,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: Offset(0, 3), // changes position of shadow
                            ),
                          ],
                        ),
                        child: Image.asset("assets/web/pdficon.png",scale: 5,),
                      ),
                      SizedBox(
                        width: width / 98,
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: whiteF7F7,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: Offset(0, 3), // changes position of shadow
                            ),
                          ],
                        ),
                        child: Image.asset("assets/web/excelicon.png",scale: 5,),
                      )
                    ],
                  ),
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(child: card(count: 500, text: 'Total Routes', color: black1111,)),
                    sizedBoxWT15,
                    Expanded(child: card(text: 'Completed', count: 450, color: black1111,)),
                    sizedBoxWT15,
                    Expanded(
                        child: card(text: "Pending Routes", count: 50,color: redD90000,)
                    ),
                  ],
                ),
                sizedBoxHT20,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 7, vertical: 7),
                    child: status_Grid(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class card extends StatelessWidget {
  const card(
      {super.key,
        required this.text,
        required this.count,
        required this.color,
      });
  final String text;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      padding: EdgeInsets.all(8),
      height: 60,
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Column(
        children: [
          Text_Widget(
            text: text,
            color: color,
            fontSize: 14,
            fontweight: FontWeight.w500,
          ),
          sizedBoxHT3,
          Text_Widget(
            color: color,
            text: count.toString(),
            fontSize: 15,
            fontweight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
