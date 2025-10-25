


import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/admin_controllers.dart';

List<String> routeNumbers=["111","123","345","349"];

void showAddSalesExicutiveDialog(
    BuildContext context) {
  var height = MediaQuery
      .of(context)
      .size
      .height;
  var width = MediaQuery
      .of(context)
      .size
      .width;
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          backgroundColor:  whiteF4F4,
          child: Container(
            width: width,
            padding: const EdgeInsets.only(
                right: 24, left: 24, top: 40, bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text_Widget(
                    text: 'Add Sales Executive',
                    fontSize: font14,
                    fontweight: wt600,
                    color: black1111,
                  ),
                  sizedBoxHT10,
                  Container(
                    decoration: BoxDecoration(
                      borderRadius:   BorderRadius.circular(30),
                      boxShadow: [const BoxShadow(
                        color: whiteEBEB,
                        spreadRadius:-5,
                        blurRadius:1,
                        offset: Offset(1, -6),)],
                    ),
                    child: SearchBar_Widget(
                      length: 600,
                      borderRadius:30,
                      borderColor: grey9B9B,
                      label: 'Search ',
                      iconSize: 18,
                      iconColor: grey8181,
                      fontSize:font14),
                  ),
                  ListView.builder(
                      shrinkWrap: true,
                      itemCount: 5,
                      itemBuilder: (context, i) {
                      return Container(
                        width: 630,
                        padding: const EdgeInsets.all(8),
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                          border:Border.all(color: whiteEEEE),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 90,
                                    width: 90,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      image: const DecorationImage(
                                        image: AssetImage("assets/images/Ahsan.png"),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: width/100,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text_Widget(
                                          text: "Ahsan Abdullah",
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        SizedBox(width:width/192),
                                        Row(
                                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "EMP ID ",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 10,
                                                            color: grey5454,
                                                            fontWeight: FontWeight.w400,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "1030",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 12,
                                                            color: blue008E,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "055 7483347",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                  SizedBox(width:width/192),
                                                  const Text_Widget(
                                                    text: "EID 784 9876 12345671",
                                                    fontSize: 10,
                                                    fontweight: FontWeight.w400,
                                                    color: grey5454,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT20,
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
                                children: [Row(
                                children: [
                                  Row(
                                    children: [
                                      Row(
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              routeNumbers.length > 1
                                                  ? Container(
                                                padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                                decoration: const BoxDecoration(
                                                  borderRadius: BorderRadius.only(
                                                    topRight: Radius.circular(26),
                                                    bottomRight: Radius.circular(26),
                                                  ),
                                                  color: blueDBF3,
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Text_Widget(
                                                      text: "In charge Route",
                                                      fontSize: 10,
                                                      fontweight: FontWeight.w400,
                                                      color: blue2C3F,
                                                    ),
                                                    sizedBoxWT5,

                                                    SingleChildScrollView(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Row(
                                                        children: [
                                                          ...routeNumbers.map((route) {
                                                            return Padding(
                                                              padding: const EdgeInsets.only(left: 5),
                                                              child: Container(
                                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                                decoration: BoxDecoration(
                                                                  color: whiteFFFF,
                                                                  borderRadius: BorderRadius.circular(18),
                                                                ),
                                                                child: Center(
                                                                  child: Text_Widget(
                                                                    text: route,
                                                                    fontSize: 12,
                                                                    fontweight: FontWeight.w400,
                                                                    color: Colors.black,
                                                                  ),
                                                                ),
                                                              ),
                                                            );
                                                          }),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                                  : Container(
                                                padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                                decoration: const BoxDecoration(
                                                  borderRadius: BorderRadius.only(
                                                    topRight: Radius.circular(26),
                                                    bottomRight: Radius.circular(26),
                                                  ),
                                                  color: blueDBF3,
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Text_Widget(
                                                      text: "In charge Route",
                                                      fontSize: 10,
                                                      fontweight: FontWeight.w400,
                                                      color: blue2C3F,
                                                    ),
                                                    sizedBoxWT5,
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius: BorderRadius.circular(18),
                                                      ),
                                                      child: Center(
                                                        child: Text_Widget(
                                                          text: routeNumbers[0],
                                                          fontSize: 12,
                                                          fontweight: FontWeight.w400,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              sizedBoxWT5,
                                            ],

                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),Row(
                                children: [
                                  Image.asset(
                                    'assets/whatsAppButton.png',
                                    scale: 2.8,
                                  ),
                                  SizedBox(width:width/192),
                                  Image.asset(
                                    'assets/callButton.png',
                                    scale: 2.8,
                                  ),
                                ],
                              ),],)

                            ],
                          ),
                        ),
                      );
                    }
                  )

                ],
              ),
            ),
          ),
        );
      });
}

void showChangeRouteDialog(BuildContext context,String staffId,String regionId,String routeNo,String from) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {

      return AlertDialog(
        backgroundColor: whiteF4F4,
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        content: Container(
          width: 400,
          padding: const EdgeInsets.symmetric(vertical: 1),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              sizedBoxHT10,
              Text_Widget(
                text: 'Change Route',
                fontSize: font14,
                fontweight: wt600,
                color: black1111,
              ),
              Container(
                height: 59,
                width: 500,
                margin:
                const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(
                    vertical: 3, horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Consumer<AdminProvider>(
                  builder:
                      (context, categoryProvider, child) {
                    return DropdownButtonHideUnderline(
                      child:DropdownButton<String>(
                        value: categoryProvider.regionModelList
                            .map((e) => e.regionName)
                            .contains(categoryProvider.selectedRegion)
                            ? categoryProvider.selectedRegion
                            : null,
                        hint: const Text("Select Region", style: TextStyle(color: Colors.black)),
                        items: categoryProvider.regionModelList.map((region) {
                          return DropdownMenuItem<String>(
                            value: region.regionName,
                            child: Text(
                              region.regionName,
                              style: const TextStyle(fontSize: 16, color: Colors.black),
                            ),
                          );
                        }).toList(),
                        onChanged: categoryProvider.regionEditable
                            ? (value) {
                          categoryProvider.updateRegion(value!, context);
                        }
                            : null,
                        icon: const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
                      ),

                    );
                  },
                ),
              ),
              sizedBoxHT10,
              Consumer<AdminProvider>(
                builder: (context,provider,child) {
                  return Container(
                    height: 59,
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: provider.selectedRegion.isEmpty
                        ? Container(
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "Please select a region",
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    )
                        : Builder(
                      builder: (_) {
                        // Filter routes based on selected region
                        final filteredRoutes = provider.routeDetailsList
                            .where((route) => route.region == provider.selectedRegion)
                            .map((route) => route.routeNo)
                            .toList();

                        if (filteredRoutes.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "No routes available ",
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          );
                        }

                        return DropdownButtonFormField<String>(
                          value: provider.selectedRoutes.isNotEmpty &&
                              filteredRoutes.contains(provider.selectedRoutes.first)
                              ? provider.selectedRoutes.first
                              : null,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 10),
                          ),
                          hint: const Text("Select Route", style: TextStyle(color: Colors.black)),
                          items: filteredRoutes.map((routeNo) {
                            return DropdownMenuItem<String>(
                              value: routeNo,
                              child: Text(routeNo),
                            );
                          }).toList(),
                          onChanged: (selected) {
                            if (selected != null) {
                              provider.updateRoutes([selected]);
                            }
                          },
                          icon: const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
                        );
                      },
                    ),
                  );
                }
              ),

              sizedBoxHT20,
              from == 'salesMan'? Consumer<AdminProvider>(
                  builder: (context, staffValue, child) {
                    return Container(
                      height: 59,
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child:DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: staffValue.selectedSection.isNotEmpty
                              ? staffValue.selectedSection
                              : null,
                          hint: const Text("Select Section",
                              style: TextStyle(color: Colors.black)),
                          items: staffValue.sectionOptions.map((section) {
                            return DropdownMenuItem<String>(
                              value: section,
                              child: Text(section,
                                  style: const TextStyle(
                                      fontSize: 16, color: Colors.black)),
                            );
                          }).toList(),
                          onChanged: (value) {
                            staffValue.updateSection(value!);
                          },
                          icon: const Icon(Icons.keyboard_arrow_down_outlined,
                              color: Colors.black),
                          isExpanded: true,
                        ),
                      ),

                    );
                  }
              ):const SizedBox(),
              sizedBoxHT20,
              Consumer<AdminProvider>(
                builder: (context,value,child) {
                  return Row(
                    children: [
                      Expanded(
                          child: SecondaryButton_Widget(
                              text: 'Cancel',
                              onPressed: () {
                                Navigator.pop(context);
                              })),
                      sizedBoxWT10,
                      Expanded(
                        child: PrimaryButton_Widget(
                          text: "Submit",
                          showLoader: value.changeRoute,
                          onPressed: () async {
                            value.changeRoute=true;
                            await value.replaceStaffRoute(context,from,staffId,routeNo, value.selectedRoutes.first);
                            value.changeRoute=false;
                            value.fetchStaffData(regionId,routeNo);

                            // Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
                  );
                }
              ),
            ],
          ),
        ),
      );
    },
  );
}
