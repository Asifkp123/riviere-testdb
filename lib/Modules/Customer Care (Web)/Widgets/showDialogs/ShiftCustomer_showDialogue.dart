import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/PaymentType_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Admin(web)/models/adminModels.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../route_dropdown_widget.dart';

class ShiftCustomer_showDialogue extends StatelessWidget {
  const ShiftCustomer_showDialogue({super.key});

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
                  text: "Shift Location",
                  fontSize: font12,
                  fontweight: wt600,
                  color: black1111,
                ),
                sizedBoxWT150,
                const Icon(
                  Icons.cancel,
                  color: whiteFFFF,
                  size: 25,
                )
              ],
            ),
            sizedBoxHT5,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Select Region",
                              style: TextStyle(
                                fontSize: font10,
                                fontWeight: wt400,
                                color: grey9B9B,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8), // Add some spacing
                        Consumer<CustomerCareWebMainProvider>(
                          builder: (context, provider, child) {
                            return
                              SizedBox(
                                // color: Colors.red,
                                width: width / 3.1,

                                child: Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: provider.regionsList.asMap().entries.map((entry) {
                                final index = entry.key;
                                final region = entry.value;
                                return GestureDetector(
                                  onTap: () {
                                    provider.selectRegion(index);
                                  },
                                  child: Container(
                                    width: width / 10,
                                    height: height / 26,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      color: region.isSelected ? blue8ED0 : whiteFFFF,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.location_on_rounded,
                                          color: region.isSelected ? whiteFFFF : grey5454,
                                          size: 14,
                                        ),
                                        sizedBoxWT5,
                                        Text(
                                          region.regionName,
                                          style: TextStyle(
                                            fontSize: font10,
                                            fontWeight: wt400,
                                            color: region.isSelected ? whiteFFFF : grey5454,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                                ));
                          },
                        ),
                      ],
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
                      ],
                    ),


                    const SizedBox(height: 16),

                    // Region selector
                    const RouteSelector(),
                    const SizedBox(height: 20),
                    sizedBoxHT5,
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "101",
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
                    sizedBoxHT5,
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                            text: "12.401370, 75.716531",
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
                          text: "Sytreet Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Strret Name",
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
                    sizedBoxHT5,
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Demo Lamdmark",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                    sizedBoxHT10,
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
                    sizedBoxHT5,
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                  ],
                ),
                sizedBoxWT25,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Building Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT20,
                        Text_Widget(
                          text: "Floor Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT30,
                        Text_Widget(
                          text: "Room Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 13,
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
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 13,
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
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 13,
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
                    sizedBoxHT10,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "DSR",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT110,
                        Text_Widget(
                          text: "Bottles carried during shift",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 8.3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "5",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 8.3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "3",
                            fontSize: font10,
                            fontweight: wt400,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Shifting Date",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        sizedBoxWT80,
                        Text_Widget(
                          text: "Bottles need in new location",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 8.3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "10-11-2024",
                                fontSize: font10,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              const Icon(
                                Icons.calendar_month,
                                color: blue3F9D,
                                size: 15,
                              )
                            ],
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          height: height / 22,
                          width: width / 8.3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text_Widget(
                            text: "5",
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
                          text: "Customer Message",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 22,
                      width: width / 4,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text_Widget(
                        text: "Customer Message",
                        fontSize: font10,
                        fontweight: wt400,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              children: [
                sizedBoxHT10,
                Container(
                  height: height / 14,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, top: 7),
                    child: Text_Widget(
                      text: "Customer Message",
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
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
                        const Icon(Icons.keyboard_arrow_up_sharp)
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
                        const Icon(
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
                  height: height / 10,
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
                                const Icon(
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
                                const CircleAvatar(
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
                                const CircleAvatar(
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
                Container(
                  height: height / 28,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Add other product",
                        fontSize: font11,
                        fontweight: wt400,
                        color: blue3F9D,
                      ),
                      sizedBoxWT5,
                      const Icon(
                        Icons.add,
                        color: blue3F9D,
                        size: 14,
                      ),
                      sizedBoxWT10,
                    ],
                  ),
                ),
                sizedBoxHT10,
                Row(
                  children: [
                    const Icon(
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
                const PaymentType_Widget(),
                const AssignToCheckbox(),
                // chckbuton
                sizedBoxHT25,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: height / 23,
                      width: width / 3.9,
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
                      width: width / 3.9,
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
