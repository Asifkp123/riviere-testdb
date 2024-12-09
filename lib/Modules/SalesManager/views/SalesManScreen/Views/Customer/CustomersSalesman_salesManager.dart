import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/Customer/CustomerDetails_salesmanSalesManager.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomersSalesman_salesManager extends StatelessWidget {
  const CustomersSalesman_salesManager({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Customers',
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          children: [
            SearchBar_Widget(
              label: "Search",
              textColor: grey9B9B,
            ),
            sizedBoxHT10,
            Container(
              color: whiteFFFF,
              child: HorizontalCalendar(),
            ),
            sizedBoxHT10,
            Container(
              height: height / 35,
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(25)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text_Widget(
                    text: "Total Customers : ",
                    fontSize: font14,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                  Text_Widget(
                    text: "14",
                    fontSize: font14,
                    fontweight: wt700,
                    color: blue3F9D,
                  )
                ],
              ),
            ),
            sizedBoxHT10,
            Expanded(
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 18),
                      child: InkWell(
                        onTap: () {
                          callNext(
                              CustomerDetails_salesmanSalesManager(), context);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/corporate_fare.png",
                                    scale: 4,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: "Demo Building Name",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Container(
                                    width: width / 3,
                                    height: height / 32,
                                    decoration: BoxDecoration(
                                      color: whiteF7F7,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                      child: Text_Widget(
                                        text: "Enquiry : 05-07-2024",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT8,
                                  Container(
                                    width: width / 3,
                                    height: height / 32,
                                    decoration: BoxDecoration(
                                      color: whiteF7F7,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                      child: Text_Widget(
                                        text: "Follow Up : 05-07-2024",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 10),
                                    decoration: BoxDecoration(
                                        color: whiteF9F9,
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(15),
                                          bottomRight: Radius.circular(15),
                                        )),
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 8),
                                          decoration: BoxDecoration(
                                              color: blue008E,
                                              borderRadius:
                                                  BorderRadius.circular(15)),
                                          child: Column(
                                            children: [
                                              Text_Widget(
                                                text: "Room",
                                                fontSize: 14,
                                                fontweight: FontWeight.w500,
                                                color: blueDBF3,
                                              ),
                                              Text_Widget(
                                                text: "306",
                                                fontSize: 20,
                                                fontweight: FontWeight.w700,
                                                color: whiteFFFF,
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT5,
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/petBottles/bttle.png",
                                              scale: 4,
                                            ),
                                            Text_Widget(
                                              text: "15",
                                              fontSize: 16,
                                              fontweight: FontWeight.w600,
                                              color: blue2C3F,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  sizedBoxWT5,
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          // width: width / 1.44,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: const Color.fromARGB(
                                                125, 244, 244, 245),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 7, horizontal: 13),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                  text:
                                                      'Muhammed Muflih Ibn Saidalavi',
                                                  color: black0000,
                                                  fontweight: wt500,
                                                  fontSize: font13),
                                              sizedBoxHT5,
                                              Row(
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text_Widget(
                                                        text: '055 7483347 ',
                                                        fontSize: font13,
                                                        color: grey5A5A,
                                                      ),
                                                      Text_Widget(
                                                        text: 'J14602',
                                                        fontSize: font13,
                                                        color: grey5A5A,
                                                      ),
                                                    ],
                                                  ),
                                                  Expanded(
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            print(
                                                                'map Button clicked');
                                                          },
                                                          child: Image.asset(
                                                            'assets/mapButton.png',
                                                            scale: 2.9,
                                                          ),
                                                        ),
                                                        sizedBoxWT10,
                                                        InkWell(
                                                          onTap: () {
                                                            print(
                                                                'whatapp Button clicked');
                                                          },
                                                          child: Image.asset(
                                                            'assets/whatsAppButton.png',
                                                            scale: 2.9,
                                                          ),
                                                        ),
                                                        sizedBoxWT10,
                                                        InkWell(
                                                          onTap: () {
                                                            print(
                                                                'call Button clicked');
                                                          },
                                                          child: Image.asset(
                                                            'assets/callButton.png',
                                                            scale: 2.9,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 13,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 5,
                                                      horizontal: 6),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            42),
                                                    color: whiteFFFF,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      const Icon(
                                                        Icons
                                                            .corporate_fare_outlined,
                                                        color: black0000,
                                                        size: 14,
                                                      ),
                                                      const SizedBox(
                                                        width: 2,
                                                      ),
                                                      Text_Widget(
                                                        text: '1025',
                                                        fontSize: font14,
                                                        fontweight: wt500,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 5,
                                                      horizontal: 8),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            42),
                                                    color: whiteFFFF,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Image.asset(
                                                        "assets/icons/stacks.png",
                                                        scale: 4,
                                                      ),
                                                      const SizedBox(
                                                        width: 2,
                                                      ),
                                                      Text_Widget(
                                                        text: '5',
                                                        fontSize: font14,
                                                        fontweight: wt500,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                sizedBoxWT8,
                                                Image.asset(
                                                  "assets/images/img1111.png",
                                                  scale: 3,
                                                )
                                              ],
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: blue2C3F,
                                              size: 15,
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
