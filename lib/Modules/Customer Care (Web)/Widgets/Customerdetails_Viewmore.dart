import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/CustomerDetails_edit.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Customerdetails_Viewmore extends StatefulWidget {
  String CustID;


   Customerdetails_Viewmore({super.key,required this.CustID});

  @override
  State<Customerdetails_Viewmore> createState() =>
      _Customerdetails_ViewmoreState();
}

class _Customerdetails_ViewmoreState extends State<Customerdetails_Viewmore> {
  bool _isDropdownVisible = false;

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
      child: Consumer<CustomerCareWebMainProvider>(
        builder: (context,value,child) {
          return Column(
            children: [
              _isDropdownVisible
                  ?
                  //  sizedBoxHT25,
                  // if (_isDropdownVisible)

                  Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Customer Details",
                              fontSize: font14,
                              fontweight: wt600,
                              color: black1111,
                            ),
                            InkWell(
                              onTap: _toggleDropdown,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _isDropdownVisible
                                      ? Row(
                                          children: [
                                            Text_Widget(
                                              text: "View Less",
                                              fontSize: font11,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            Icon(
                                              Icons.keyboard_arrow_up,
                                              color: blue3F9D,
                                              size: 12,
                                            ),
                                          ],
                                        )
                                      : Row(
                                          children: [
                                            Text_Widget(
                                              text: "View More",
                                              fontSize: font11,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            Icon(
                                              Icons.keyboard_arrow_down,
                                              color: blue3F9D,
                                              size: 12,
                                            ),
                                          ],
                                        ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text_Widget(
                                  text:value.getCustomerValue("CUSTOMER_NAME", "-"),

                                  // text: "Muhammed Faris KK",
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Container(
                                      height: height / 35,
                                      width: width / 10,
                                      decoration: BoxDecoration(
                                        color: blueF3FF,
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: Center(
                                          child: Text_Widget(
                                            text:value.getCustomerValue("CUSTOMER_CATEGORY", "-"),
                                        fontSize: font10,
                                        color: blue3F9D,
                                        fontweight: wt600,
                                      )),
                                    ),
                                    sizedBoxWT5,
                                    CircleAvatar(
                                      backgroundColor: blueF3FF,
                                      radius: 10,
                                      child: Icon(
                                        Icons.copy,
                                        color: blue3F9D,
                                        size: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: greenCB00,
                                  radius: 15,
                                  child: Icon(
                                    Icons.phone,
                                    color: whiteFFFF,
                                    size: 13,
                                  ),
                                ),
                                sizedBoxWT20,
                                CircleAvatar(
                                  backgroundColor: greenCB00,
                                  radius: 15,
                                  child: Icon(
                                    Icons.chat,
                                    color: whiteFFFF,
                                    size: 13,
                                  ),
                                ),
                                sizedBoxWT20,
                                InkWell(
                                  onTap: () async {
                                    print("presssssss");
                                    print("mmmmmmmmmm${value.getCustomerValue("CUSTOMER_ID", "-")}");
                                    print("mm idd${widget.CustID}");
                                    await value.loadCustomerForEdit(widget.CustID);
                                    // showDialog(
                                    //   context: context,
                                    //   builder: (BuildContext context) {
                                    //    return EditCustomerCareDetails(cusID: widget.CustID,);
                                    //
                                    //    },
                                    //
                                    // );

                                    // Only show dialog if customer data was found
                                    if (value.customerDetails != null) {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return EditCustomerCareDetails(cusID: widget.CustID);
                                        },
                                      );
                                    } else {
                                      showSnackbar(context, "Customer not found. Please try again.");

                                    }

                                  },
                                  child: Container(
                                    width: width / 17,
                                    height: height / 25,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: blue8ED0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.edit,
                                          color: whiteFFFF,
                                          size: 15,
                                        ),
                                        sizedBoxWT5,
                                        Text_Widget(
                                          text: "Edit",
                                          fontSize: font10,
                                          fontweight: wt500,
                                          color: whiteFFFF,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Customer Status",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("CUSTOMER_STATUS", "-"),
                                  fontSize: font12,
                                  fontweight: wt700,
                                  color: greenCB00,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Phone Number 1",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("CUSTOMER_PHONE", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Phone Number 2",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("CUSTOMER_PHONE", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Customer ID",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("CUSTOMER_ID", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Email",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("EMAIL_ID", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: blue8ED0,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Street Name",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("STREET_NAME", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Sales Executive",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text: "Executive Name",
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Building Number",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("BUILDING_NUMBER", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Previous Supplier",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  // text: "Rainbow Water LLC",
                                  text:value.getCustomerValue("CURRENT_SUPPLIER", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Weekly Average Consumption",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
                                  fontSize: font12,
                                  fontweight: wt700,
                                  color: blue8ED0,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Phone Number 2",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("CUSTOMER_PHONE", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "WhatsApp Number 2",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("WHATSAPP_NUMBER", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Service Day",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  // text: "Monday",
                                  text:value.getServiceDay("DELIVARY_DATE", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Emirates",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("REGION", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Main Road",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("MAIN_ROAD", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Salesman",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text: "Salesman Name",
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Floor",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("FLOOR", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Previous Weekly Consumption",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("WEEKLY_CONSUMPTION", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Customer Price",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  // text: "6.5AED",
                                  text:"${value.getCustomerValue("BOTTLE_PRIZE", "-")} AED",
                                  // text:value.getCustomerValue("BOTTLE_PRIZE", "-"),
                                  fontSize: font12,
                                  fontweight: wt700,
                                  color: blue3F9D,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "WhatsApp Number",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("WHATSAPP_NUMBER", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Joined Date",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  // text: "12-02-2022",
                                  text:value.getFormattedDate("ADDED_BY_DATE_MILLIS", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Next Service Date",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getFormattedDate("DELIVARY_DATE", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Location",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("BUILDING_LOCATION", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: blue8ED0,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Landmark",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("LAND_MARK", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Building Name",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("BUILDING_NAME", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Room Number",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("ROOM_NUMBER", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                sizedBoxHT20,
                                Text_Widget(
                                  text: "Route",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("ROUTE_NUMBER", "-"),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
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
                                Text_Widget(
                                  text: "Remarks",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                                Text_Widget(
                                  text:value.getCustomerValue("REMARKS", "-"),
                                  // text: "Business customer - deliver during office hours (10 AM - 4 PM)",
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: black1111,
                                ),

                              ],
                            ),
                          ],
                        )
                        //add/./////
                      ],
                    )
                    : Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Customer Details",
                                fontSize: font14,
                                fontweight: wt600,
                                color: black1111,
                              ),
                              InkWell(
                                onTap: _toggleDropdown,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _isDropdownVisible
                                        ? Row(
                                            children: [
                                              Text_Widget(
                                                text: "View Less",
                                                fontSize: font11,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                              Icon(
                                                Icons.keyboard_arrow_up,
                                                color: blue3F9D,
                                                size: 12,
                                              ),
                                            ],
                                          )
                                        : Row(
                                            children: [
                                              Text_Widget(
                                                text: "View More",
                                                fontSize: font11,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                              Icon(
                                                Icons.keyboard_arrow_down,
                                                color: blue3F9D,
                                                size: 12,
                                              ),
                                            ],
                                          ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Text_Widget(
                                    text:value.getCustomerValue("CUSTOMER_NAME", "-"),
  
                                    // text: "Muhammed Faris KK",
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    children: [
                                      Container(
                                        height: height / 35,
                                        width: width / 10,
                                        decoration: BoxDecoration(
                                          color: blueF3FF,
                                          borderRadius: BorderRadius.circular(18),
                                        ),
                                        child: Center(
                                            child: Text_Widget(
                                              text:value.getCustomerValue("CUSTOMER_CATEGORY", "-"),
  
                                          // text: "Residence Customer",
                                          fontSize: font10,
                                          color: blue3F9D,
                                          fontweight: wt600,
                                        )),
                                      ),
                                      sizedBoxWT5,
                                      CircleAvatar(
                                        backgroundColor: blueF3FF,
                                        radius: 10,
                                        child: Icon(
                                          Icons.copy,
                                          color: blue3F9D,
                                          size: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: greenCB00,
                                    radius: 15,
                                    child: Icon(
                                      Icons.phone,
                                      color: whiteFFFF,
                                      size: 13,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  CircleAvatar(
                                    backgroundColor: greenCB00,
                                    radius: 15,
                                    child: Icon(
                                      Icons.chat,
                                      color: whiteFFFF,
                                      size: 13,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () async {
                                      print("presssssss");
                                      print("mmmmmmmmmm${value.getCustomerValue("CUSTOMER_ID", "-")}");
                                      print("mm idd${widget.CustID}");
                                      await value.loadCustomerForEdit(widget.CustID);
                                      // showDialog(
                                      //   context: context,
                                      //   builder: (BuildContext context) {
                                      //    return EditCustomerCareDetails(cusID: widget.CustID,);
                                      //
                                      //    },
                                      //
                                      // );
  
                                      // Only show dialog if customer data was found
                                      if (value.customerDetails != null) {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return EditCustomerCareDetails(cusID: widget.CustID);
                                          },
                                        );
                                      } else {
                                        // Show error message if no customer found
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Customer not found. Please try again.")),
                                        );
                                      }
  
                                    },
                                    child: Container(
                                      width: width / 17,
                                      height: height / 25,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: blue8ED0,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.edit,
                                            color: whiteFFFF,
                                            size: 15,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: "Edit",
                                            fontSize: font10,
                                            fontweight: wt500,
                                            color: whiteFFFF,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Customer Status",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  Text_Widget(
                                     text:value.getCustomerValue("CUSTOMER_STATUS", "-"),
                                    // text: "Active","CUSTOMER_STATUS"
                                    fontSize: font12,
                                    fontweight: wt700,
                                    color: greenCB00,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Phone Number 1",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("CUSTOMER_PHONE", "-"),
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Emirates",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("REGION", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Location",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("BUILDING_LOCATION", "-"),
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: blue8ED0,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Landmark",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("LAND_MARK", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Floor",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("FLOOR", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Weekly Average Consumption",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("CURRENT_WEEKLY_CONSUMPTION", "-"),
  
                                    fontSize: font12,
                                    fontweight: wt700,
                                    color: blue8ED0,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Phone Number 2",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("CUSTOMER_PHONE", "-"),
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Route",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("ROUTE_NUMBER", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Street Name",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("STREET_NAME", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Building Name",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
  
                                  Text_Widget(
                                    text:value.getCustomerValue("BUILDING_NAME", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
  
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Room Number",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("ROOM_NUMBER", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Customer Price",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    // text: "6.5AED",
                                    text:"${value.getCustomerValue("BOTTLE_PRIZE", "-")} AED",
                                    fontSize: font12,
                                    fontweight: wt700,
                                    color: blue3F9D,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
  
                                    text: "WhatsApp Number",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("WHATSAPP_NUMBER", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Service Day",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getServiceDay("DELIVARY_DATE", "-"),
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Main Road",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("MAIN_ROAD", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                    text: "Building Number",
                                    fontSize: font9,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text:value.getCustomerValue("BUILDING_NUMBER", "-"),
  
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT45,
                                ],
                              )
                            ],
                          ),
                        ],
                      ),
            ],
          );
        }
      ),
    );
  }
}
