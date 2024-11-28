import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ContainerWithBackButton.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Information_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Results_advancedsearch_Transparent.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/resultContainer.dart';

import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class AdvancedSearch extends StatelessWidget {
  const AdvancedSearch({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT25,
            ContainerWithBackButton(),
            sizedBoxHT10,
            Container(
              margin: EdgeInsets.only(top: 5, left: 16, right: 16),
              height: height / 7,
              width: width / 1,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: -4,
                    blurRadius: 13,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 15, top: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: "Customer Message",
                      fontSize: font10,
                      fontweight: wt600,
                      color: blue3F9D,
                    ),
                    TextField(
                      keyboardType: TextInputType.text,
                      // controller: emailController,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        // labelText: "Customer Message",
                        hintText: "Type here...",
                        contentPadding: EdgeInsets.zero,
                        hintStyle: TextStyle(
                          color: grey9B9B,
                          fontSize: font10,
                          fontWeight: wt400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            sizedBoxHT10,

            //3rd container
            Container(
              margin: EdgeInsets.only(top: 5, left: 16, right: 16),
              // height:height/1.8,
              // width: width/1,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    sizedBoxHT15,
                    //1st row
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "Phone Number",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Container(
                                  height: height / 23,
                                  width: width / 18,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                        text: "050",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                      Icon(
                                        Icons.keyboard_arrow_down,
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT5,
                                Container(
                                  height: height / 23,
                                  width: width / 6,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    child: Text_Widget(
                                      text: "9215489",
                                      fontSize: font10,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: "Building Number",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  sizedBoxWT40,
                                  Text_Widget(
                                    text: "Location Code",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  height: height / 23,
                                  width: width / 9.3,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: "80",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                sizedBoxWT10,
                                Container(
                                  height: height / 23,
                                  width: width / 9.3,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: "M-10",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "Weekly Consumption",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  height: height / 23,
                                  width: width / 4.45,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    child: Text_Widget(
                                      text: "5",
                                      fontSize: font10,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "Customer Category",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                    height: height / 23,
                                    width: width / 4.5,
                                    decoration: BoxDecoration(
                                        color: greyF4F4,
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: "Residence Customer",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          Icon(
                                            Icons.keyboard_arrow_down,
                                            size: 14,
                                          ),
                                        ],
                                      ),
                                    )),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "Main Road",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                    height: height / 23,
                                    width: width / 4.5,
                                    decoration: BoxDecoration(
                                        color: greyF4F4,
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 5),
                                      child: Text_Widget(
                                        text: "Sheikh Zayed Road",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    )),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "Sales Executive",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                    height: height / 23,
                                    width: width / 4.5,
                                    decoration: BoxDecoration(
                                        color: greyF4F4,
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 5),
                                      child: Text_Widget(
                                        text: "Raheem MP",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    )),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxWT10,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "WhatsApp Number",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Container(
                                  height: height / 23,
                                  width: width / 18,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                        text: "050",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                      Icon(
                                        Icons.keyboard_arrow_down,
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT5,
                                Container(
                                  height: height / 23,
                                  width: width / 6,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    child: Text_Widget(
                                      text: "9215489",
                                      fontSize: font10,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: "Floor Number",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  sizedBoxWT40,
                                  Text_Widget(
                                    text: "Room Number",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  height: height / 23,
                                  width: width / 9.3,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: "5",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                sizedBoxWT8,
                                Container(
                                  height: height / 23,
                                  width: width / 9.3,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: "508",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "Service Day",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  height: height / 23,
                                  width: width / 4.5,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: "Monday",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "Customer ID",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  height: height / 23,
                                  width: width / 4.5,
                                  decoration: BoxDecoration(
                                      color: greyF4F4,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    child: Text_Widget(
                                      text: "A35031",
                                      fontSize: font10,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "Street Name",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                    height: height / 23,
                                    width: width / 4.5,
                                    decoration: BoxDecoration(
                                        color: greyF4F4,
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 5),
                                      child: Text_Widget(
                                        text: "Shaikh Zayed bin Sultan Street",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    )),
                              ],
                            ),
                            sizedBoxHT15,
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: "Salesman",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                    height: height / 23,
                                    width: width / 4.5,
                                    decoration: BoxDecoration(
                                        color: greyF4F4,
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 5),
                                      child: Text_Widget(
                                        text: "Asif RT",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                    )),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxWT10,
                        Column(
                          children: [
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: "Emirates",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          sizedBoxWT100,
                                          Text_Widget(
                                            text: "Route",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          height: height / 23,
                                          width: width / 9.3,
                                          decoration: BoxDecoration(
                                              color: greyF4F4,
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: "Abu Dhabi",
                                                  fontSize: font10,
                                                  fontweight: wt400,
                                                  color: black1111,
                                                ),
                                                Icon(
                                                  Icons.keyboard_arrow_down,
                                                  size: 14,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT8,
                                        Container(
                                          height: height / 23,
                                          width: width / 9.3,
                                          decoration: BoxDecoration(
                                              color: greyF4F4,
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Text_Widget(
                                                text: "60",
                                                fontSize: font10,
                                                fontweight: wt400,
                                                color: black1111,
                                              ),
                                              Icon(
                                                Icons.keyboard_arrow_down,
                                                size: 14,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT15,
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: "Location Name",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                            height: height / 23,
                                            width: width / 4.5,
                                            decoration: BoxDecoration(
                                                color: greyF4F4,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                              child: Text_Widget(
                                                text: "Abu Dhabi",
                                                fontSize: font10,
                                                fontweight: wt400,
                                                color: black1111,
                                              ),
                                            )),
                                      ],
                                    ),
                                    sizedBoxHT15,
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: "Next Service Date",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          height: height / 23,
                                          width: width / 4.5,
                                          decoration: BoxDecoration(
                                              color: greyF4F4,
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 10),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: "10-12-2024",
                                                  fontSize: font10,
                                                  fontweight: wt400,
                                                  color: black1111,
                                                ),
                                                Icon(
                                                  Icons.keyboard_arrow_down,
                                                  size: 14,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxWT15,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: "Building Name",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          height: height / 23,
                                          width: width / 4.5,
                                          decoration: BoxDecoration(
                                              color: greyF4F4,
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text:
                                                      "Al Maqtaa Residence Building",
                                                  fontSize: font10,
                                                  fontweight: wt400,
                                                  color: black1111,
                                                ),
                                                Icon(
                                                  Icons.keyboard_arrow_down,
                                                  size: 14,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT15,
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: "Landmark",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                            height: height / 23,
                                            width: width / 4.5,
                                            decoration: BoxDecoration(
                                                color: greyF4F4,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                              child: Text_Widget(
                                                text: "Near Lal Market",
                                                fontSize: font10,
                                                fontweight: wt400,
                                                color: black1111,
                                              ),
                                            )),
                                      ],
                                    ),
                                    sizedBoxHT15,
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: "Customer Prize",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          height: height / 23,
                                          width: width / 4.5,
                                          decoration: BoxDecoration(
                                              color: greyF4F4,
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 5),
                                            child: Text_Widget(
                                              text: "7 AED",
                                              fontSize: font10,
                                              fontweight: wt400,
                                              color: black1111,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: Text_Widget(
                                    text: "Customer Name",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: height / 23,
                                      width: width / 2.15,
                                      decoration: BoxDecoration(
                                          color: greyF4F4,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        child: Text_Widget(
                                          text: "Muhammed Abid Ali Rahman KC ",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: "Email ID",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                            height: height / 23,
                                            width: width / 4.5,
                                            decoration: BoxDecoration(
                                                color: greyF4F4,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                              child: Text_Widget(
                                                text: "abidalirahman@gmail.com",
                                                fontSize: font10,
                                                fontweight: wt400,
                                                color: black1111,
                                              ),
                                            )),
                                      ],
                                    ),
                                    sizedBoxHT15,
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: "Previous Supplier",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                            height: height / 23,
                                            width: width / 4.5,
                                            decoration: BoxDecoration(
                                                color: greyF4F4,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                              child: Text_Widget(
                                                text: "Rainbow Water LLC",
                                                fontSize: font10,
                                                fontweight: wt400,
                                                color: black1111,
                                              ),
                                            )),
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxWT20,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: "Joined Date",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                            height: height / 23,
                                            width: width / 4.5,
                                            decoration: BoxDecoration(
                                                color: greyF4F4,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                              child: Text_Widget(
                                                text: "10-01-2022",
                                                fontSize: font10,
                                                fontweight: wt400,
                                                color: black1111,
                                              ),
                                            )),
                                      ],
                                    ),
                                    sizedBoxHT15,
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text_Widget(
                                        text: "Previous Weekly Consumption",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                            height: height / 23,
                                            width: width / 4.5,
                                            decoration: BoxDecoration(
                                                color: greyF4F4,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                              child: Text_Widget(
                                                text: "4",
                                                fontSize: font10,
                                                fontweight: wt400,
                                                color: black1111,
                                              ),
                                            )),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),

                    sizedBoxHT25,
                    //2nd row for buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: width / 2.18,
                          height: height / 15,
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: greyE9E9)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.settings_backup_restore_sharp,
                                size: 12,
                              ),
                              Text_Widget(
                                text: "Clear all",
                                fontSize: font12,
                                fontweight: wt600,
                                color: grey5454,
                              )
                            ],
                          ),
                        ),
                        sizedBoxWT20,
                        InkWell(
                          onTap: () {
                            showGeneralDialog(
                              barrierLabel: "Label",
                              barrierDismissible: true,
                              barrierColor: Colors.black.withOpacity(0.5),
                              transitionDuration: Duration(milliseconds: 700),
                              context: context,
                              pageBuilder: (context, anim1, anim2) {
                                return Align(
                                  alignment: Alignment.bottomCenter,
                                  child: resultsadvancedSearch_transparent(),
                                );
                              },
                              transitionBuilder:
                                  (context, anim1, anim2, child) {
                                return SlideTransition(
                                  position: Tween(
                                          begin: Offset(0, 1),
                                          end: Offset(0, 0))
                                      .animate(anim1),
                                  child: child,
                                );
                              },
                            );

                            // showDialog(
                            //   context: context,
                            //   builder: (context) {
                            //     return Information_TransparentContainer();
                            //   },
                            // );
                          },
                          child: Container(
                            width: width / 2.18,
                            height: height / 15,
                            decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: greyE9E9)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.search,
                                  size: 15,
                                  color: whiteFFFF,
                                ),
                                Text_Widget(
                                  text: "Search",
                                  fontSize: font12,
                                  fontweight: wt600,
                                  color: whiteFFFF,
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT15,
                  ],
                ),
              ),
            ),
            sizedBoxHT25,
            //Results
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Results",
                    fontSize: font15,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
            sizedBoxHT25,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                resultContainerWidget(
                  name: 'Muhammed Faris kk',
                ),
                resultContainerWidget(
                  name: 'Sabir Ali MN',
                ),
              ],
            ),
            sizedBoxHT120,
          ],
        ),
      ),
    );
  }
}
