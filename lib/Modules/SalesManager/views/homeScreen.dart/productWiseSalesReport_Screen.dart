import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class ProductWiseSalesReportScreen extends StatelessWidget {
   ProductWiseSalesReportScreen({super.key});

  List<String>petBottles=
  [
    "Riviere Cup 200 ml",
    "Riviere 330 ml",
    "Riviere 500 ml",
    "Riviere 1.5 Ltr"

  ];
  List<String>accessories=
  [
    "Dispenser",
    "Cooler",
    "Bottle Rak",
    "Cup Older"

  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Product wise sales Report",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Consumer<MainProvider>(
                builder: (context,mainPro,_) {
                return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => mainPro.selectFromDate(context),
                      child: Container(
                        width: width/2.25,
                        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: black1111,
                            ),
                            SizedBox(width: 5,),
                            mainPro.selectedFromDateSalesManager != null
                                ? Text(DateFormat('dd/MM/yyyy')
                                .format(mainPro.selectedFromDateSalesManager!))
                                :  Text("From Date",
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                )),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => mainPro.selectToDate(context),
                      child: Container(
                        width: width/2.25,
                        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: black1111,
                            ),
                            SizedBox(width: 5,),
                            mainPro.selectedToDateSalesManager != null
                                ? Text(DateFormat('dd/MM/yyyy')
                                .format(mainPro.selectedToDateSalesManager!))
                                :  Text("To Date",
                                style: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                )),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }
            ),

            SizedBox(height: 24,),

            Text("Five Gallon Bottle",
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                )),

            SizedBox(height: 13,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 5,vertical: 7),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height:45,
                          width: width/7.4,
                          padding:EdgeInsets.symmetric(vertical: 2,horizontal: 9),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(9),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 3.64,
                                spreadRadius: 0,
                                offset: Offset(0, 0),
                                color: black0000.withOpacity(0.08)
                              ),
                            ]
                          ),
                            child:Image.asset("assets/Bottle.png",fit: BoxFit.cover,)
                        ),
                        SizedBox(width: 8,),
                        Text("Five Gallon Bottle",
                            style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ))
                      ],
                    ),

                  ),

                  Text("500",
                      style: GoogleFonts.poppins(
                        color: black1111,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      )),

                  Text("10,000 AED",
                      style: GoogleFonts.poppins(
                        color: black1111,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      )),
                ],
              ),
            ),
            sizedBoxHT15,
            Text("Pet Bottles",
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                )),

            SizedBox(height: 12,),

            Expanded(
                child: ListView.separated(
                  separatorBuilder: (BuildContext context,int index){
                    return SizedBox(height: 13,);
                  },
                  itemCount: petBottles.length,
                    itemBuilder: (BuildContext context,int index){
                    var item = petBottles[index];
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 5,vertical: 7),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                  height:45,
                                  width: width/7.4,
                                  padding:EdgeInsets.symmetric(vertical: 2,horizontal: 9),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(9),
                                      boxShadow: [
                                        BoxShadow(
                                            blurRadius: 3.64,
                                            spreadRadius: 0,
                                            offset: Offset(0, 0),
                                            color: black0000.withOpacity(0.08)
                                        ),
                                      ]
                                  ),
                                  child:
                                  index==0?Image.asset("assets/images/bottleCup.png",fit: BoxFit.cover,):
                                  Image.asset("assets/images/dispossibleBottle.png",fit: BoxFit.fitHeight,)
                              ),
                              SizedBox(width: 8,),
                              Text(item,
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                  ))
                            ],
                          ),

                        ),

                        Text("500",
                            style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            )),

                        Text("10,000 AED",
                            style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            )),
                      ],
                    ),
                  );
                })),

            sizedBoxHT15,
            Text("Accessories",
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                )),

            SizedBox(height: 12,),

            Expanded(
                child: ListView.separated(
                    separatorBuilder: (BuildContext context,int index){
                      return SizedBox(height: 13,);
                    },
                    itemCount: accessories.length,
                    itemBuilder: (BuildContext context,int index){
                      var item =accessories[index];
                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: 5,vertical: 7),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                      height:45,
                                      width: width/7.4,
                                      padding:EdgeInsets.symmetric(vertical: 2,horizontal: 9),
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(9),
                                          boxShadow: [
                                            BoxShadow(
                                                blurRadius: 3.64,
                                                spreadRadius: 0,
                                                offset: Offset(0, 0),
                                                color: black0000.withOpacity(0.08)
                                            ),
                                          ]
                                      ),
                                      child:
                                      index==0?Image.asset("assets/dispenser_Img.png",fit: BoxFit.fill,):
                                      index==1?Image.asset("assets/cooler.png",fit: BoxFit.fill,):
                                      index==2?Image.asset("assets/bottleRak.png",fit: BoxFit.fill,):
                                      Image.asset("assets/cupOlder.png",fit: BoxFit.fill,)
                                  ),
                                  SizedBox(width: 8,),
                                  Text(item,
                                      style: GoogleFonts.poppins(
                                        color: black1111,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                      ))
                                ],
                              ),

                            ),

                            Text("500",
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                )),

                            Text("10,000 AED",
                                style: GoogleFonts.poppins(
                                  color: black1111,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                )),
                          ],
                        ),
                      );
                    })),

          ],
        ),
      ),

    );
  }
}
