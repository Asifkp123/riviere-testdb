import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Profile/previousloc_customer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Branch Manager (web)/Branch Controller/branchProvider.dart';
import '../BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import '../Home/views/HomeScreen/homeScreenForSubscriberApp.dart';

class ShiftlocCustomer extends StatelessWidget {
  const ShiftlocCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Shift Location',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor: Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: Column(
                    children: [
                      Container(
                        width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color:
                              Colors.white, // Background color of the container
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                  0x0F000000), // Equivalent to #0000000F
                              offset: Offset(
                                  0, 0), // No horizontal or vertical offset
                              blurRadius: 10, // Creates a 10px blur
                              spreadRadius:
                                  0.2, // Spreads the shadow outward by 0.2px
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            children: [
                              Container(
                                width: width / 3,
                                height: 250,
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage("assets/gif/loc.gif"),
                                        fit: BoxFit.fill)),
                              ),
                              InkWell(
                                onTap: () {
                                  callNext(PreviouslocCustomer(), context);
                                },
                                child: Container(
                                  width: width / 2.5,
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors
                                        .white, // Background color of the container
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                            0x1A000000), // Equivalent to #0000001A
                                        offset: Offset(0,
                                            0), // Horizontal and vertical offsets
                                        blurRadius: 0, // No blur
                                        spreadRadius:
                                            1, // Spread outward by 1px
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Text_Widget(
                                      text: "Previous Locations",
                                      fontSize: 12,
                                      fontweight: FontWeight.w600,
                                      color: blue2C3F,
                                    ),
                                  ),
                                ),
                              ),
                              sizedBoxHT10,
                              SizedBox(
                                width: width / 1.4,
                                child: Text_Widget(
                                  textAlign: TextAlign.center,
                                  text:
                                      "Click on Previous History to view previously shifted locations.",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                              ),
                              sizedBoxHT15
                            ],
                          ),
                        ),
                      ),
                      sizedBoxHT15,
                      Container(
                          width: width,
                          padding:
                              EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors
                                .white, // Background color of the container
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                    0x1A000000), // Equivalent to #0000000F
                                offset: Offset(
                                    0, 0), // No horizontal or vertical offset
                                blurRadius: 10, // Creates a 10px blur
                                spreadRadius:
                                    0.2, // Spreads the shadow outward by 0.2px
                              ),
                            ],
                          ),
                          child: TextFormField(
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: black1111),
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                labelText: "Emirates",
                                labelStyle: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w300,
                                    color: grey9B9B)),
                          )),
                      sizedBoxHT15,
                      Container(
                          width: width,
                          padding:
                              EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors
                                .white, // Background color of the container
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                    0x1A000000), // Equivalent to #0000000F
                                offset: Offset(
                                    0, 0), // No horizontal or vertical offset
                                blurRadius: 10, // Creates a 10px blur
                                spreadRadius:
                                    0.2, // Spreads the shadow outward by 0.2px
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: blue008E),
                                  decoration: InputDecoration(
                                      border: InputBorder.none,
                                      labelText: "Location",
                                      labelStyle: GoogleFonts.poppins(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w300,
                                          color: grey9B9B)),
                                ),
                              ),
                              Image.asset(
                                "assets/icons/map.png",
                                scale: 3,
                              )
                            ],
                          )),
                      sizedBoxHT15,
                      Container(
                          width: width,
                          padding:
                              EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors
                                .white, // Background color of the container
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                    0x1A000000), // Equivalent to #0000000F
                                offset: Offset(
                                    0, 0), // No horizontal or vertical offset
                                blurRadius: 10, // Creates a 10px blur
                                spreadRadius:
                                    0.2, // Spreads the shadow outward by 0.2px
                              ),
                            ],
                          ),
                          child: TextFormField(
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: black1111),
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                labelText: "Street Name",
                                labelStyle: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w300,
                                    color: grey9B9B)),
                          )),
                      sizedBoxHT15,
                      Container(
                          width: width,
                          padding:
                              EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors
                                .white, // Background color of the container
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                    0x1A000000), // Equivalent to #0000000F
                                offset: Offset(
                                    0, 0), // No horizontal or vertical offset
                                blurRadius: 10, // Creates a 10px blur
                                spreadRadius:
                                    0.2, // Spreads the shadow outward by 0.2px
                              ),
                            ],
                          ),
                          child: TextFormField(
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: black1111),
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                labelText: "Landmark",
                                labelStyle: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w300,
                                    color: grey9B9B)),
                          )),
                      sizedBoxHT15,
                      Container(
                          width: width,
                          padding:
                              EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors
                                .white, // Background color of the container
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                    0x1A000000), // Equivalent to #0000000F
                                offset: Offset(
                                    0, 0), // No horizontal or vertical offset
                                blurRadius: 10, // Creates a 10px blur
                                spreadRadius:
                                    0.2, // Spreads the shadow outward by 0.2px
                              ),
                            ],
                          ),
                          child: TextFormField(
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: black1111),
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                labelText: "Building Name",
                                labelStyle: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w300,
                                    color: grey9B9B)),
                          )),
                      sizedBoxHT15,
                      Container(
                          width: width,
                          padding:
                              EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors
                                .white, // Background color of the container
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                    0x1A000000), // Equivalent to #0000000F
                                offset: Offset(
                                    0, 0), // No horizontal or vertical offset
                                blurRadius: 10, // Creates a 10px blur
                                spreadRadius:
                                    0.2, // Spreads the shadow outward by 0.2px
                              ),
                            ],
                          ),
                          child: TextFormField(
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: black1111),
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                labelText: "Building Number",
                                labelStyle: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w300,
                                    color: grey9B9B)),
                          )),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                back(context);
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 15),
                width: width / 3,
                decoration: BoxDecoration(
                    color: Colors.white, // Background color of the container
                    boxShadow: [
                      BoxShadow(
                        color:
                            const Color(0x1A000000), // Equivalent to #0000000F
                        offset:
                            Offset(0, 0), // No horizontal or vertical offset
                        blurRadius: 10, // Creates a 10px blur
                        spreadRadius:
                            0.2, // Spreads the shadow outward by 0.2px
                      ),
                    ], // Background color of the container
                    borderRadius: BorderRadius.circular(50)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: "Cancel",
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: blue2C3F,
                    ),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () {
                alertloc(context);
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 15),
                width: width / 1.8,
                decoration: BoxDecoration(
                    color: blue2C3F, // Background color of the container
                    borderRadius: BorderRadius.circular(50)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: "Shift Location",
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: whiteFFFF,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void alertloc(
  BuildContext context,
) {
  List<String> names = [
    "Carry it with you.",
    "Give over the items to the salesman.",
  ];
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text_Widget(
        textAlign: TextAlign.center,
        text: "Shift Location Instructions",
        fontSize: 16,
        fontweight: FontWeight.w600,
        color: black1111,
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      backgroundColor: whiteFFFF,
      content: Container(
        width: width,
        child: Consumer<CustomerProvider>(builder: (context, val, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: width / 0.5,
                child: Text_Widget(
                  textAlign: TextAlign.center,
                  text:
                      "You've requested a location change. Please either keep your belongings or hand them over to the salesman.",
                  fontSize: 14,
                  fontweight: FontWeight.w400,
                  color: black1111,
                ),
              ),
              sizedBoxHT10,
              Text_Widget(
                textAlign: TextAlign.center,
                text: "Choose your choice",
                fontSize: 16,
                fontweight: FontWeight.w500,
                color: black1111,
              ),
              sizedBoxHT10,
              ListView.builder(
                shrinkWrap: true,
                itemCount: names.length,
                itemBuilder: (context, index) {
                  return Consumer<CustomerProvider>(
                    builder: (context, val, child) {
                      return Container(
                        width: width,
                        margin: EdgeInsets.only(bottom: 10),
                        padding: EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color:
                              Colors.white, // Background color of the container
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                  0x1A000000), // Equivalent to #0000000F
                              offset: Offset(
                                  0, 0), // No horizontal or vertical offset
                              blurRadius: 10, // Creates a 10px blur
                              spreadRadius:
                                  0.2, // Spreads the shadow outward by 0.2px
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text_Widget(
                                text: names[index],
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                            ),
                            Transform.scale(
                              scale: 1.2,
                              child: Checkbox(
                                activeColor: green34C7,
                                shape: const CircleBorder(),
                                checkColor: Colors.white,
                                value: val.selectedIndex == index,
                                side:
                                    const BorderSide(color: grey9B9B, width: 1),
                                onChanged: (bool? value) {
                                  if (value == true) {
                                    val.selectIndex(index);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          );
        }),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  width: width / 2,
                  decoration: BoxDecoration(
                      color: Colors.white, // Background color of the container
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                              0x1A000000), // Equivalent to #0000000F
                          offset:
                              Offset(0, 0), // No horizontal or vertical offset
                          blurRadius: 10, // Creates a 10px blur
                          spreadRadius:
                              0.2, // Spreads the shadow outward by 0.2px
                        ),
                      ], // Background color of the container
                      borderRadius: BorderRadius.circular(50)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Cancel",
                        fontSize: 12,
                        fontweight: FontWeight.w600,
                        color: blue2C3F,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT5,
            Expanded(
              child: TextButton(
                onPressed: () async {
                  // back(context);
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  String? regionName =
                  prefs.getString("region");
                  callNext(
                      BottomNavigationBarForSubscriberCustomer(
                        customerId: '',
                        registerType: '',
                        customerName: '',
                        buildingLocation: '',
                        regionName: regionName!,
                      ),
                      context);
                },
                child: Container(
                  width: width / 2,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                      color: blue2C3F, borderRadius: BorderRadius.circular(50)),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Submit",
                        fontSize: 12,
                        fontweight: FontWeight.w600,
                        color: whiteFFFF,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
