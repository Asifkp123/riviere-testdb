import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class CashierscreenBm extends StatelessWidget {
   CashierscreenBm({super.key});

  List<String> names = ["Total Routes", "Completed", "Pending Routes"];
  List<String> count = ["500", "450", "50"];

  List<String> gridcount = [
    "Total Sales Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
  ];
  List<String> gridname = [
    "13,360 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
  ];
  List<String> headimage = [
    "",
    "",
    "assets/images/cash Icon.png",
    "assets/images/credit-card-svgrepo-com (1) 1.png",
    "assets/web/images/mobile_off_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/web/images/smartphone_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/web/images/credit_card_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/images/credit red.png",
    "assets/images/credit green.png",
    "assets/images/company-enterprise-icon 1.png",

  ];
  List<String> headname = [
    "",
    "",
    "Sales By Cash",
    "Sales By Credit",
    "Sales By Offline Coupon",
    "Sales By Online Coupon",
    "Sales By Card",
    "Penalty",
    "Company Adjustment",
    "Corporate Customers",

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body:
      SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin:EdgeInsets.symmetric(horizontal: 30,vertical: 10),
              padding:   EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Row(
                children: [
                  Container(
                    padding:EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: whiteFFFF,
                        border: Border.all(color: greyF4F5),
                        shape:  BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color:whiteEBEB.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(1, 1), // Changes position of shadow
                          ),
                        ]
                    ),
                    child: Icon(CupertinoIcons.back,size: 25,color: black0000,),
                  ),
                  sizedBoxWT25,
                  Text_Widget(text: 'Cashier', fontSize: font18,fontweight: wt500,color: black0000,)
                ],
              ),
            ),
            Container(
              margin:EdgeInsets.symmetric(horizontal: 30,vertical: 10),
              padding:   EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Column(
                children: [
                  Row(
                    children: [
                     Expanded(
                       child: SizedBox(
                         child: Row(
                           children: [
                             Container(
                               decoration:
                               BoxDecoration(borderRadius: BorderRadius.circular(10)),
                               child: Image.asset(
                                 "assets/web/images/ariffkhanimage.png",
                                 scale: 16,
                               ),
                             ),
                             sizedBoxWT8,
                             Column(
                               children: [
                                 Text_Widget(
                                   text: "Arif Khan",
                                   fontSize: 14,
                                   fontweight: FontWeight.w500,
                                   color: Colors.black,
                                 ),
                                 sizedBoxHT5,
                                 Text_Widget(
                                   text: "EMP ID : 1244",
                                   fontSize: 10,
                                   fontweight: FontWeight.w400,
                                   color: grey5454,
                                 )
                               ],
                             ),
                           ],
                         ),
                       ),
                     ) ,
                      sizedBoxWT8,
                      Expanded(
                        child:  Container(
                          height: 44,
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
                              hintText: "Search Route",
                              hintStyle:
                              TextStyle(color: grey5454,fontSize: font14,fontWeight: wt400),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT8,
                      Expanded(child: Container(
                        width: 154,
                        padding: EdgeInsets.symmetric(vertical: 9.5,),
                        margin: EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: blue3F9D, // Background color
                          borderRadius: BorderRadius.circular(28), // Rounded corners
                          boxShadow: [
                            BoxShadow(
                              color: greyDADA,
                              blurRadius: 1,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_outlined, color: whiteFFFF), // Location icon
                            SizedBox(width: 8),
                            Text_Widget(text: 'Search', fontSize: font14,color: whiteFFFF, )
                          ],
                        ),
                      ),),
                      sizedBoxWT8,
                      Expanded(
                        child: Consumer<MainProvider>(builder: (context, value, child) {
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {
                              value.dateCashier(context);
                            },
                            child: Container(
                              height: 44,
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
                                    text:  value.selectedCashierDate!= null
                                        ? "${value.selectedCashierDate!.day} - ${value.selectedCashierDate!.month} - ${value.selectedCashierDate!.year}"
                                        : "Today",
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(text: ' |', fontSize: font14),
                                  SizedBox(width: 8),
                                  Icon(Icons.calendar_month,
                                      color: Colors.black, size: 18),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                      sizedBoxWT8,

                      Center(
                        child: InkWell(
                          onTap: () {},
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: Offset(0, 4),
                                  blurRadius: 8,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Center(
                                child: SvgPicture.asset(
                                  "assets/web/icons/pdf2.svg",
                                )),
                          ),
                        ),
                      ),
                      sizedBoxWT8,
                      Center(
                        child: InkWell(
                          onTap: () {},
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: Offset(0, 4),
                                  blurRadius: 8,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Center(
                                child: SvgPicture.asset(
                                  "assets/web/icons/excel.svg",
                                )),
                          ),
                        ),
                      ),
                      sizedBoxWT220,
                    ],
                  ),

                  sizedBoxHT25,
                  GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      // childAspectRatio: 5,
                      mainAxisExtent: 90,
                      crossAxisSpacing: 14,
                      crossAxisCount: 3,
                      mainAxisSpacing: 14,
                    ),
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: names.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 13.5,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                  text: names[index],
                                  fontSize: 14,
                                  fontweight: wt500,
                                  color: index == 2 ? Colors.red : Colors.black),
                              sizedBoxHT8,
                              Text_Widget(
                                  text: count[index],
                                  fontSize: 21,
                                  fontweight: wt600,
                                  color: index == 2 ? Colors.red : Colors.black),
                            ],
                          ));
                    },
                  ),
                  sizedBoxHT25,
                  GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      // childAspectRatio: 3.5,
                        crossAxisSpacing: 14,
                        crossAxisCount: 3,
                        mainAxisSpacing: 14,
                        mainAxisExtent: 140),
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: headname.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap: () {
                          // if (index == 0) {
                          //   provider.showHeadCashierTotalSales();
                          // } else if (index == 1) {
                          //   provider.showHeadCashierTotalReceived();
                          // } else if (index == 2) {
                          //   provider.showSalesByCashScreenHC();
                          // } else if (index == 3) {
                          //   provider.showSalesByCreditScreenHC();
                          // } else if (index == 4) {
                          //   provider.showOfflineCouponScreenHC();
                          // } else if (index == 5) {
                          //   provider.showOnlineCouponScreenHC();
                          // } else if (index == 6) {
                          //   provider.showSalesByCardScreenHC();
                          // } else if (index == 7) {
                          //   provider.showPenaltyScreenHC();
                          // } else if (index == 8) {
                          //   provider.showCompanyAdjustmentScreenHC();
                          // } else if (index == 9) {
                          //   provider.showCorporateCustomersScreenHC();
                          // } else if (index == 10) {
                          //   provider.showMaintenanceChargeScreenHC();
                          // } else if (index == 11) {
                          //   provider.showCouponBookSaleScreenHC();
                          // }
                          // // gridcount[index]==0?callNext(const TotalSalesAmountForHeadCashiers(), context):null;
                          // // print('dnfdkjdf'+gridcount[index]);
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 2,
                                  blurRadius: 13.5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                              image: const DecorationImage(
                                  image: AssetImage(
                                    "assets/images/bachgroundmain.png",
                                  ),
                                  fit: BoxFit.fill),
                            ),
                            child: index == 0 || index == 1
                                ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text_Widget(
                                    text: gridname[index],
                                    fontSize: 32,
                                    fontweight: wt800,
                                    color: index == 0
                                        ? blue3F9D
                                        : index == 1
                                        ? greenC346
                                        : Colors.black),
                                sizedBoxHT8,
                                Text_Widget(
                                    text: gridcount[index],
                                    fontSize: 12,
                                    fontweight: wt500,
                                    color: index == 2
                                        ? Colors.red
                                        : Colors.black),
                              ],
                            )
                                : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: whiteEBEB,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        headimage[index],
                                        scale: 3.8,
                                      ),
                                      SizedBox(width: 5), // Adjust spacing
                                      Text_Widget(
                                        text: headname[index],
                                        fontSize: 14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT28,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                              text: "20",
                                              fontSize: 24,
                                              fontweight: wt600,
                                              color: index == 0
                                                  ? orange770A
                                                  : index == 1
                                                  ? blueAFC2
                                                  : index == 2
                                                  ? orange770A
                                                  : index == 3
                                                  ? blueAFC2
                                                  : index == 4
                                                  ? blue51C2
                                                  : index == 5
                                                  ? green500
                                                  : index ==
                                                  6
                                                  ? green71000
                                                  : index == 7
                                                  ? red70000
                                                  : index == 8
                                                  ? greenC5000
                                                  : index == 9
                                                  ? blue8ED0
                                                  : index == 10
                                                  ? greenA500
                                                  : index == 11
                                                  ? violet13A2
                                                  : blue51C2),
                                          Text_Widget(
                                            text: "Count",
                                            fontSize: 12,
                                            fontweight: wt500,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                    ),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text_Widget(
                                                  text: "170",
                                                  fontSize: 24,
                                                  fontweight: wt600,
                                                  color: index == 0
                                                      ? orange770A
                                                      : index == 1
                                                      ? blueAFC2
                                                      : index == 2
                                                      ? orange770A
                                                      : index == 3
                                                      ? blueAFC2
                                                      : index == 4
                                                      ? blue51C2
                                                      : index ==
                                                      5
                                                      ? green500
                                                      : index == 6
                                                      ? green71000
                                                      : index == 7
                                                      ? red70000
                                                      : index == 8
                                                      ? greenC5000
                                                      : index == 9
                                                      ? blue8ED0
                                                      : index == 10
                                                      ? greenA500
                                                      : index == 11
                                                      ? violet13A2
                                                      : blue51C2),
                                              Text_Widget(
                                                  text: "AED",
                                                  fontSize: 16,
                                                  fontweight: wt600,
                                                  color: grey5454),
                                            ],
                                          ),
                                          Text_Widget(
                                            text: "Payments",
                                            fontSize: 12,
                                            fontweight: wt500,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )),
                      );
                    },
                  ),
                  sizedBoxHT12,



                ],
              ),
            ),
          ],
        ),
      )
      ,

    );
  }
}
