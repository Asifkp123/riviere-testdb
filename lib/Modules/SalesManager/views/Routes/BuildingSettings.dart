import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../controllers/salesManager/salesManagerMainProvider.dart';

class BuildingSettings extends StatelessWidget {
  String routeNumber;
  BuildingSettings({super.key,required this.routeNumber});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Building Settings',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: SafeArea(
        child: Consumer<SalesManagerMainProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                        width:width/2.5,
                        height: 40,
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        child: WeekdayDropdown(routeNo: routeNumber,),
                      ),
                    
                    Consumer<SalesManagerMainProvider>(
                      builder: (context,managerPro,_) {
                        return InkWell(
                          onTap: (){
                            final today = DateFormat('EEEE').format(managerPro.routeSelectedDate);
                            managerPro.setWeekDay(routeNumber,today);
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            child: Icon(Icons.refresh,
                              size: 30,
                                color: cl000000,
                            ),
                          ),
                        );
                      }
                    ),
                  ],
                ),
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
                      ?  Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5)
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
                      final orderNumber = provider.buildingOrderMap[building.buildingId] ?? 0;
        
        
                      AlignmentGeometry alignment = Alignment.center;
                      if (currentSection == "Section A") {
                        alignment = Alignment.centerLeft;
                      }
                      else if (currentSection == "Section B") {
                        alignment = Alignment.centerRight;
                      }
        
                      return Consumer<SalesManagerMainProvider>(
                        builder: (context1,managerPro,_) {
                          return GestureDetector(
                            onLongPress: () {
                              print(building.buildingId);
                              managerPro.orderController.text = orderNumber.toString();
                              showOrderChangeDialog(
                                context,
                                managerPro,
                                building.buildingId,
                                building.buildingName,
                                routeNumber
                              );
                            },
                            child: Padding(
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
                            ),
                          );
                        }
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class WeekdayDropdown extends StatelessWidget {
  final String routeNo;
  const WeekdayDropdown({super.key, required this.routeNo});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManagerMainProvider>(
      builder: (context, provider, child) {
        final border = OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Colors.grey,
            width: 1.2,
          ),
        );

        return DropdownButtonFormField<String>(
          value: provider.selectedWeekDay,
          hint: const Text("Select a Day"),

          items: provider.weekdays.map((day) {
            return DropdownMenuItem(
              value: day,
              child: Text(day),
            );
          }).toList(),

          onChanged: (val) {
            provider.setWeekDay(routeNo, val);
          },

          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade100,

            contentPadding:
            const EdgeInsets.symmetric(horizontal: 8, vertical: 0),

            enabledBorder: border,
            focusedBorder: border,
            errorBorder: border,
            focusedErrorBorder: border,
          ),
        );
      },
    );
  }
}


void showOrderChangeDialog(
    BuildContext context,
    SalesManagerMainProvider provider,
    String? buildingId,
    String buildingName,
    String routeNumber,
    ) {

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: clFFFFFF,
        title: Text("Change Order",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Set new order for $buildingName",
              style: GoogleFonts.poppins(fontSize: 13),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: provider.orderController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Enter order number",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              final newOrder = int.tryParse(provider.orderController.text.trim());

              if (newOrder == null || newOrder < 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Invalid order number")),
                );
                return;
              }

              Navigator.pop(context);

              await provider.updateBuildingOrderNumber(
                buildingId!,
                newOrder,
                routeNumber
              );

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Order updated successfully")),
              );
            },
            child: const Text("Save"),
          ),
        ],
      );
    },
  );
}
