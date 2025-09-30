import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../controllers/salesManager/salesManagerMainProvider.dart';

class BuildingSettings extends StatelessWidget {
  BuildingSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Building Settings',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: Consumer<SalesManagerMainProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        color: blue56CF,
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 1.5),
                      ),
                      sizedBoxWT3,
                      const CircleAvatar(
                        backgroundColor: blue56CF,
                        radius: 2,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: "Salesman - A",
                        fontSize: font12,
                        fontweight: wt600,
                        color: blue56CF,
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Text_Widget(
                        text: "Salesman - B",
                        fontSize: font12,
                        fontweight: wt600,
                        color: orange770A,
                      ),
                      sizedBoxWT3,
                      const CircleAvatar(
                        backgroundColor: orange770A,
                        radius: 2,
                      ),
                      sizedBoxWT3,
                      Container(
                        color: orange770A,
                        padding: EdgeInsets.symmetric(horizontal: 38, vertical: 1.5),
                      ),
                    ],
                  )
                ],
              ),
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: provider.sectionASalesmanName,
                      fontSize: font12,
                      fontweight: wt600,
                      color: blue56CF,
                    ),
                    Text_Widget(
                      text: provider.sectionBSalesmanName,
                      fontSize: font12,
                      fontweight: wt600,
                      color: orange770A,
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              Expanded(
                child: provider.isLoadingForBuildingSettings
                    ?  Image.asset('assets/loading.gif', scale: 4.5)
                    : provider.buildingSettingsList.isEmpty
                        ? Center(child: Text("No Buildings Found",style: GoogleFonts.poppins(fontSize: 15,color: Colors.grey,fontWeight: FontWeight.w500),))
                        : ListView.builder(
                  itemCount: provider.buildingSettingsList.length,
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  itemBuilder: (context86, index) {
                    final building = provider.buildingSettingsList[index];
                    final buildingNumber = building.buildingNumber;
                    final number = buildingNumber.isNotEmpty?buildingNumber:"--";
                    // final currentSection = provider.getSection(buildingNumber);
                    final currentSection = building.section;
                    Color cardColor = Colors.black;

                    AlignmentGeometry alignment = Alignment.center;
                    if (currentSection == "Section A") {
                      alignment = Alignment.centerLeft;
                    }
                    else if (currentSection == "Section B") {
                      alignment = Alignment.centerRight;
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Align(
                        alignment: alignment,
                        child: Dismissible(
                          key: Key("building_$number"),
                          direction: DismissDirection.horizontal,

                          // Swipe section ................................

                          confirmDismiss: (direction) async {
                            String targetSection = direction == DismissDirection.endToStart ? "A" : "B";

                            // Swipe section ................................

                            if (targetSection != currentSection) {
                              bool? confirm = await showDialog<bool>(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title:  Text('Confirm Section Change',style: GoogleFonts.poppins(
                                      fontSize: 18,fontWeight: FontWeight.w500
                                    ),),
                                    content: Text('Are you sure you want to move Building ${building.buildingName} to Section $targetSection?',
                                        style: GoogleFonts.poppins(
                                            fontSize: 15,fontWeight: FontWeight.w400
                                        )
                                    ),
                                    actions: <Widget>[
                                      TextButton(
                                        onPressed: () => Navigator.of(context).pop(false),
                                        child: Text('Cancel'),
                                      ),
                                      TextButton(
                                        onPressed: () => Navigator.of(context).pop(true),
                                        child: const Text('Confirm'),
                                      ),
                                    ],
                                  );
                                },
                              );

                              if (confirm == true) {
                                await provider.updateBuildingSection(
                                    building.buildingId,
                                    building.routeNumber,
                                    targetSection
                                );


                                provider.setSection(number, targetSection);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Building $number moved to Section $targetSection')),
                                );
                              }
                            }

                            return false;
                          },
                          background: Container(
                            alignment: Alignment.centerLeft,
                            color: Colors.grey.withOpacity(0.3),
                            child: const Padding(
                              padding: EdgeInsets.only(left: 20),
                              child: Icon(Icons.arrow_forward, color: orange770A),
                            ),
                          ),
                          secondaryBackground: Container(
                            alignment: Alignment.centerRight,
                            color: Colors.grey.withOpacity(0.3),
                            child: const Padding(
                              padding: EdgeInsets.only(right: 20),
                              child: Icon(Icons.arrow_back, color: blue56CF),
                            ),
                          ),
                          child: Container(
                            width: MediaQuery.of(context).size.width / 1.2,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: whiteFFFF,
                              image: const DecorationImage(
                                image: AssetImage("assets/deliverInfoCardBgImage.png"),
                                scale: 3,
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: number,
                                        // text: "555",
                                        fontSize: font17,
                                        fontweight: wt700,
                                        color: currentSection == "A" ? blue56CF :
                                        currentSection == "B" ? orange770A : Colors.black,
                                      ),
                                      Text_Widget(
                                        text: building.buildingName,
                                        fontSize: font17,
                                        fontweight: wt700,
                                        color: currentSection == "A" ? blue56CF :
                                        currentSection == "B" ? orange770A : Colors.black,
                                        textOverflow: TextOverflow.ellipsis,
                                      )
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/water_bottle.png",
                                      scale: 2.5,
                                      color: currentSection == "A" ? blue56CF :
                                      currentSection == "B" ? orange770A : Colors.black,
                                    ),
                                    sizedBoxWT8,
                                    Text_Widget(
                                      text: building.dsrBottles.toString(),
                                      fontSize: font16,
                                      fontweight: wt600,
                                      color: currentSection == "A" ? blue56CF :
                                      currentSection == "B" ? orange770A : Colors.black,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}