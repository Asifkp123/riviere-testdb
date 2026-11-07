import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/AddotherProduct_DropDown.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/PaymentType_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/ToggleButton.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';

class ExistingCustomer_showDialog extends StatefulWidget {
  String region;
   ExistingCustomer_showDialog({super.key,required this.region});

  @override
  State<ExistingCustomer_showDialog> createState() =>
      _ExistingCustomer_showDialogState();
}

class _ExistingCustomer_showDialogState
    extends State<ExistingCustomer_showDialog> {
  //for radio button
  int _paymentType = 1;
  //for toggle button

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.region.isNotEmpty) {
        context
            .read<CustomerCareWebMainProvider>()
            .listenToStoreInventoryStock(region: widget.region);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                sizedBoxWT220,
                Text_Widget(
                  text: "Existing Customer",
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
                sizedBoxWT150,
                InkWell(
                  onTap:(){
                    finish(context);
                  },
                  child: CircleAvatar(
                    backgroundColor: whiteFFFF,
                    radius: 11,
                    child: Icon(
                      Icons.close,
                      color: black1111,
                      size: 11,
                    ),
                  ),
                )
              ],
            ),
            sizedBoxHT10,
            Container(
              height: height / 12,
              width: width / 1.9,
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: -4,
                      blurRadius: 13,
                      offset: Offset(0, 5),
                    ),
                  ]),
              child: Padding(
                padding: const EdgeInsets.only(left: 10, top: 7),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: "Customer Message",
                      fontSize: font11,
                      fontweight: wt600,
                      color: blue3F9D,
                    ),
                    Text_Widget(
                      text: "Type Here",
                      fontSize: font9,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                  ],
                ),
              ),
            ),
            sizedBoxHT8,
            Column(
              children: [
                Row(
                  children: [
                    Text_Widget(
                      text: "Select Region",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey9B9B,
                    ),
                  ],
                ),
                sizedBoxHT5,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: blue8ED0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: whiteFFFF,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Dubai",
                            fontSize: font10,
                            fontweight: wt400,
                            color: whiteFFFF,
                          )
                        ],
                      ),
                    ),
                    // sizedBoxWT5,
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Abu Dhabi",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Al Ain",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Sharjah",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: width / 10,
                      height: height / 26,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: grey5454,
                            size: 14,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Ajman",
                            fontSize: font10,
                            fontweight: wt400,
                            color: grey5454,
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
            sizedBoxHT20,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Customer Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Rahman Ali",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Mobile Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "+971-28765432",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    Row(
                      children: [
                        Transform.scale(
                          scale: 0.8,
                          child: Radio(
                            value: 1,
                            groupValue: _paymentType,
                            onChanged: (val) => setState(() {
                              _paymentType = val! as int;
                            }),
                            activeColor: blue8ED0,
                          ),
                        ),
                        Text_Widget(
                          text: "Same As a Whatsapp Number",
                          fontSize: font8,
                          color: black1111,
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text_Widget(
                          text: "WhatsApp Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "+971-28765432",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,

                    ///radio
                    Row(
                      children: [
                        Text_Widget(
                          text: "Email",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "customer@gmail.com",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Location",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "Dubai",
                            fontSize: font10,
                            fontweight: wt400,
                            color: blue8ED0,
                          ),
                          Image.asset("assets/mapButton.png"),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Street Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Street Name",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Main Road",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "road Name",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Landmark",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Landmark",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                sizedBoxWT25,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Building Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Demo Building Name",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Route",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT30,
                        Text_Widget(
                          text: "Building Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: "Floor",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT20,
                        Text_Widget(
                          text: "Room Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 24,
                          width: width / 18,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "101 A",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 24,
                          width: width / 18,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "101 A",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 24,
                          width: width / 18,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "2",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 24,
                          width: width / 18,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "149",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        )
                      ],
                    ),
                    sizedBoxHT29,
                    sizedBoxHT3,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Weekly Consumption",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT50,
                        sizedBoxWT20,
                        Text_Widget(
                          text: "Bottle Prize",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 8.3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "2",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 8.3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "6.5 AED",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Five Gallon",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT15,
                        Text_Widget(
                          text: "Mini Dispenser",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT15,
                        Text_Widget(
                          text: "Cool Dispenser",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 13,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "4",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 13,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "4",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 13,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "4",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        )
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Product Status",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT25,
                        Text_Widget(
                          text: "Product Status",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT25,
                        Text_Widget(
                          text: "Product Status",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 13,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "4",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 13,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "4",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 13,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "4",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        )
                      ],
                    ),
                    sizedBoxHT15,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Number of dispenser",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "District Name",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT20,
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.remove_circle,
                                color: red30000,
                                size: 15,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Do Not Disturb",
                                fontSize: font10,
                                fontweight: wt400,
                                color: black1111,
                              ),
                            ],
                          ),
                          ToggleButton(),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            sizedBoxHT10,
            Column(
              children: [
                Row(
                  children: [
                    Text_Widget(
                      text: "Remarks",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey9B9B,
                    ),
                  ],
                ),
                sizedBoxHT5,
                Container(
                  height: height / 23,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Preffered Delivery Time 8AM - 12PM",
                          fontSize: font10,
                          fontweight: wt400,
                          color: black1111,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT20,
                Container(
                  height: height / 23,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Order",
                          fontSize: font11,
                          fontweight: wt700,
                          color: black1111,
                        ),
                        sizedBoxWT250,
                        Icon(Icons.keyboard_arrow_up_sharp)
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                Row(
                  children: [
                    Text_Widget(
                      text: "Order Date",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey9B9B,
                    ),
                  ],
                ),
                sizedBoxHT5,
                Container(
                  height: height / 23,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "12-10-2024",
                          fontSize: font11,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        Icon(
                          Icons.calendar_month,
                          color: blue3F9D,
                          size: 17,
                        )
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                Container(
                  height: height / 8,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 12),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Five Gallon Bottle",
                              fontSize: font12,
                              fontweight: wt400,
                              color: blue3F9D,
                            ),
                            Text_Widget(
                              text: "6.5 AED / Bottle",
                              fontSize: font12,
                              fontweight: wt400,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.sell_outlined,
                                  size: 17,
                                ),
                                sizedBoxWT10,
                                Text_Widget(
                                  text: "Sales",
                                  fontSize: font12,
                                  fontweight: wt600,
                                  color: black1111,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: blueF3FF,
                                  radius: 12,
                                  child: Icon(
                                    Icons.remove,
                                    color: blue3F9D,
                                    size: 15,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text_Widget(
                                  text: "12",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: black1111,
                                ),
                                sizedBoxWT10,
                                CircleAvatar(
                                  radius: 12,
                                  backgroundColor: blueF3FF,
                                  child: Icon(
                                    Icons.add,
                                    color: blue3F9D,
                                    size: 15,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,

                AddOtherProductDropDown(region: widget.region, from: 'existing customer',),

                //add other product
                sizedBoxHT10,
                Row(
                  children: [
                    Icon(
                      Icons.verified,
                      color: greenC759,
                      size: 17,
                    ),
                    sizedBoxWT5,
                    Text_Widget(
                      text: "Very Urgent Order",
                      fontSize: font10,
                      fontweight: wt500,
                      color: grey5454,
                    )
                  ],
                ),
                sizedBoxHT10,

                PaymentType_Widget(),
                //radiobutton
                Row(
                  children: [
                    Text_Widget(
                      text: "Assign to",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                  ],
                ),
                //checklbox
                AssignToCheckbox(),
                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: height / 23,
                      width: width / 3.85,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: black0000.withAlpha(20),
                        ),
                      ),
                      child: Center(
                          child: Text_Widget(
                        text: "Cancel",
                        fontSize: font11,
                        fontweight: wt600,
                        color: blue3F9D,
                      )),
                    ),
                    Container(
                      height: height / 23,
                      width: width / 3.85,
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                          child: Text_Widget(
                        text: "Submit",
                        fontSize: font11,
                        fontweight: wt600,
                        color: whiteFFFF,
                      )),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
