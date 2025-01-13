import 'package:flutter/material.dart';

import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomerdetailsViewCRM_GM extends StatefulWidget {
  const CustomerdetailsViewCRM_GM({super.key});

  @override
  State<CustomerdetailsViewCRM_GM> createState() =>
      _CustomerdetailsViewCRM_GMState();
}

class _CustomerdetailsViewCRM_GMState extends State<CustomerdetailsViewCRM_GM> {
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [



          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Muhammed Faris KK",
                    fontSize: font14,
                    fontweight: wt500,
                  ),
                  sizedBoxHT5,
                  Container(
                    height: height / 35,
                    width: width / 10,
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                        child: Text_Widget(
                          text: "Residence Customer",
                          fontSize: font10,
                          color: blue3F9D,
                          fontweight: wt600,
                        )),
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
                    text: "Active",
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
                    text: "+0548392315",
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
                    text: "+0548392315",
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
                    text: "10250",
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
                    text: "customer@gmail.com",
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
                    text: "Street Name",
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
                    text: "80",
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
                    text: "Rainbow Water LLC",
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
                    text: "14",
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
                    text: "+0548392315",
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
                    text: "+0548392315",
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
                    text: "Monday",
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
                    text: "Dubai",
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
                    text: "Main Road",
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
                    text: "12",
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
                    text: "5",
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
                    text: "6.5AED",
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
                    text: "+054 839 2339",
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
                    text: "12-02-2022",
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
                    text: "10-12-2024",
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
                    text: "12.401370, 75.716531",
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
                    text: "Landmark",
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
                    text: "Shadhiya STC Building",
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
                    text: "313",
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
                    text: "106",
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
                    text:
                    "Business customer - deliver during office hours (10 AM - 4 PM)",
                    fontSize: font10,
                    fontweight: wt400,
                    color: black1111,
                  ),
                ],
              ),
            ],
          )

        ],
      ),
    );
  }
}
