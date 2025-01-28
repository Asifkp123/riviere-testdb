import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Salesdetailsscreenforhomescreentabsalescustomers extends StatelessWidget {
  const Salesdetailsscreenforhomescreentabsalescustomers({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        backgroundColor: whiteFFFF,
        title: 'Sales Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<MainProvider>(builder: (context, value, child) {
                return InkWell(
                  onTap: () {
                    value.toggle(); // Toggle function from provider
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
                          spreadRadius: 0.5,
                          blurRadius: 1,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sizedBoxHT10,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                sizedBoxHT10,
                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor: whiteFFFF,
                                  backgroundImage: AssetImage(
                                      'assets/icons/person2_Icon.png'),
                                ),
                              ],
                            ),
                            sizedBoxWT5,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: 'Muhammed Al Waris P ',
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text: '+0548392361',
                                  fontSize: font14,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.person_2_outlined,
                                        color: blue3F9D,
                                        size: 12,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 2),
                                        child: Text_Widget(
                                          text: 'Residence Customer',
                                          fontSize: font10,
                                          color: blue3F9D,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        sizedBoxHT10,
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Text_Widget(
                                //     text: "Five Gallon Bottle Prize",
                                //     color: grey9B9B,
                                //     fontSize: font12),
                                // sizedBoxHT5,
                                // Text_Widget(text: "6.5 AED", fontSize: font14),
                              ],
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      print('map Button clicked');
                                    },
                                    child: Image.asset(
                                      'assets/mapButton.png',
                                      scale: 2.5,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      print('whatapp Button clicked');
                                    },
                                    child: Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 2.5,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      print('call Button clicked');
                                    },
                                    child: Image.asset(
                                      'assets/callButton.png',
                                      scale: 2.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Text_Widget(
                            text: "Building Name",
                            color: grey9B9B,
                            fontSize: font12),
                        sizedBoxHT5,

                        Text_Widget(
                            text: "Shadhiya STC Building", fontSize: font14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Region",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: "Dubai", fontSize: font14),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Route",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: "105", fontSize: font14),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Floor",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: "12", fontSize: font14),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Room Number",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: "313", fontSize: font14),
                                ],
                              ),
                            )
                          ],
                        ),
                        sizedBoxHT10,
                        // Expanded content
                        if (value.isExpanded)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Bottle Price",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: "6.5 AED", fontSize: font14),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Customer ID",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: "12313", fontSize: font14),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Service Day",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: "Monday", fontSize: font14),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Next Service Date",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: "12/12/2024",
                                            fontSize: font14),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "WhatsApp Number",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: "+027741491", fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Email ID",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: "customer@gmail.com", fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Location",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: "Location Name", fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Street Name",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: "Street Name", fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Main Road",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: "Road Name", fontSize: font14),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Salesman",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: "Salesman Name",
                                            fontSize: font14),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Sales Executive",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: "Sales Executive Name",
                                            fontSize: font14),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Previous Supplier",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: "Rainbow Water LLC", fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Remarks",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: "Proffered deliver time 8 AM- 12 PM",
                                  fontSize: font14),
                            ],
                          ),

                        Align(
                          alignment: Alignment.centerRight,
                          child: InkWell(
                              onTap: () {
                                value.toggle(); // Toggle function from provider
                              },
                              child: Text_Widget(
                                text: value.isExpanded
                                    ? "Show Less"
                                    : "Show More",
                                fontSize: 16,
                                color: blue3F9D,
                                fontweight: wt500,
                              )),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              sizedBoxHT15,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                // width: width/1.3,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    sizedBoxHT3,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Deposit Amount',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '60 AED',
                          fontSize: font14,
                          color: blue3F9D,
                          fontweight: FontWeight.w500,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'DSR Bottles',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '5',
                          fontSize: font14,
                          color: blue3F9D,
                          fontweight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT15,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 11, vertical: 23),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(24)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Service Agreement",
                          fontSize: 15,
                          color: blue3F9D,
                          fontweight: wt500,
                        ),
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                          decoration: BoxDecoration(
                              border: Border.all(color: blue3F9D, width: 0.5),
                              borderRadius: BorderRadius.circular(11)),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/images/pdf_Img.png",
                                scale: 2.3,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: "Download PDF",
                                fontSize: 15,
                                color: blue3F9D,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "New Agreement Upgraded",
                          fontSize: 13,
                          color: black0000,
                          fontweight: wt400,
                        ),
                        sizedBoxWT5,
                        CircleAvatar(
                          radius: 7,
                          backgroundColor: greenE100,
                          child: Center(
                            child: Icon(
                              Icons.check,
                              size: 10,
                              color: whiteFFFF,
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 16),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    sizedBoxHT3,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Order Summery ',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Five Gallon Bottle ( 4 Item)',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '26 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Text_Widget(
                    //       text: 'Free of Cost ( 1 Item )',
                    //       fontSize: font14,
                    //     ),
                    //     Text_Widget(
                    //       text: '0 AED',
                    //       fontSize: font14,
                    //     ),
                    //   ],
                    // ),
                    // sizedBoxHT5,
                    // Row(
                    //   children: [
                    //     Container(
                    //       decoration: BoxDecoration(
                    //           color: blueF3FF,
                    //           borderRadius: BorderRadius.circular(26)),
                    //       child: Text_Widget(
                    //         text: 'Other Items',
                    //         fontSize: font10,
                    //         color: blue3F9D,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    // sizedBoxHT5,
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Text_Widget(
                    //       text: 'Mini Water Dispenser',
                    //       fontSize: font14,
                    //     ),
                    //     Text_Widget(
                    //       text: '50 AED',
                    //       fontSize: font14,
                    //     ),
                    //   ],
                    // ),
                    // sizedBoxHT5,
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Text_Widget(
                    //       text: '60 bottle + Cooler Coupon',
                    //       fontSize: font14,
                    //     ),
                    //     Text_Widget(
                    //       text: '420 AED',
                    //       fontSize: font14,
                    //     ),
                    //   ],
                    // ),
                    // sizedBoxHT5,
                    Divider(
                      color: grey9B9B,
                      thickness: 1,
                    ),
                    sizedBoxHT3,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Total',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                          text: '496 AED',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }
}
