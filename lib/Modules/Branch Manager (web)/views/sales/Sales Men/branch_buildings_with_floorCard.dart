import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../../../SalesManager/views/Routes/newBuidingCustomerDetails.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'bmPendingOrderDetailCard.dart';
import 'branch_building_wise_customers.dart';
// BranchBuildingsWithFloorCard

class BranchBuildingsWithFloorCard extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;

  BranchBuildingsWithFloorCard({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
      builder: (context, provider, salesHomePro, child) {
        final buildingsData = provider.filterSalesBuildingsData;
        if (provider.isBuildingLoad) {
          return  Center(
            child: SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(color: blue0DED,)),
          );
        }

        if (buildingsData == null || buildingsData.buildings.isEmpty) {
          return SizedBox(
            height: height / 2,
            child: salesHomePro.selectedStatusCategory == "Pending"
                ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 32,
                  child: Image.asset(
                    "assets/images/Vector (5).png",
                    scale: 4,
                  ),
                ),
                sizedBoxHT10,
                const Text_Widget(
                  text: "No Orders Pending!",
                  fontSize: 13,
                  fontweight: FontWeight.w500,
                ),
                sizedBoxHT5,
                const Text_Widget(
                  text: "All orders have been successfully completed",
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                ),
                sizedBoxHT15,
              ],
            )
                : salesHomePro.selectedStatusCategory == "Completed"
                ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                sizedBoxHT10,
                const Text_Widget(
                  text: "No Orders Completed!",
                  fontSize: 13,
                  fontweight: FontWeight.w500,
                ),
                sizedBoxHT5,
                const Text_Widget(
                  text: "You haven't completed any orders yet.",
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                ),
                sizedBoxHT15,
              ],
            )
                : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                sizedBoxHT10,
                const Text_Widget(
                  text: "No Orders Cancelled!",
                  fontSize: 13,
                  fontweight: FontWeight.w500,
                ),
                sizedBoxHT5,
                sizedBoxHT15,
              ],
            ),
          );
        }

        final buildingsList = buildingsData.buildingsList;

        // ✅ Convert to GridView
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Number of columns
            crossAxisSpacing: 10, // Horizontal spacing between tiles
            mainAxisSpacing: 10, // Vertical spacing between tiles
            childAspectRatio: 6, // Adjust the height/width ratio of each tile
          ),
          itemCount: buildingsList.length,
          itemBuilder: (context, index) {
            final building = buildingsList[index];
            return BuildingTile(
              fromWhere: "BUILDINGS",
              building: building,
              provider: provider,
              addedByPhone: addedByPhone,
              addedById: addedById,
              addedByName: addedByName,
            );
          },
        );
      },
    );
  }
}




class BuildingTile extends StatelessWidget {
  final dynamic building;
  final SalesManProvider provider;
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;

  BuildingTile({
    super.key,
    required this.building,
    required this.provider,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
    final isExpanded = provider.isBuildingExpanded(building.name);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7),
      width: double.infinity,
      decoration: BoxDecoration(
        color: blue3F9D,
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage("assets/deliverInfoCardBgImage.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          // Building header (always visible)
          InkWell(
            onTap: () => _showFloorsDialog(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  // Building icon
                  const CircleAvatar(
                    backgroundImage: AssetImage('assets/icons/buildingIcon.png'),
                    radius: 15.64,
                  ),
                  const SizedBox(width: 12),

                  // Building details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${building.routeNumber} ${building.section.replaceFirst('Section ', '')} - ${building.name}",
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  'assets/icons/water_bottle.png',
                                  color: whiteFFFF,
                                  scale: 3,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${building.totalBottles}',
                                  style: const TextStyle(
                                    color: whiteFFFF,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Container(
                                  height: 31,
                                  width: 31,
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      isExpanded
                                          ? Icons.keyboard_arrow_up
                                          : Icons.keyboard_arrow_down,
                                      color: blue3F9D,
                                      size: 25,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 5),
          // Floor list (visible when expanded)
          if (isExpanded) _buildFloorsList(context),
        ],
      ),
    );
  }

  void _showFloorsDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        final isWideScreen = MediaQuery.of(context).size.width > 800;

        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isWideScreen ? 600 : MediaQuery.of(context).size.width * 0.9,
              maxHeight: MediaQuery.of(context).size.height * 0.8,
            ),
            child: StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  title: Text(
                    "Floors in ${building.name}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  content: SizedBox(
                    width: double.maxFinite,
                    height: MediaQuery.of(context).size.height * 0.6,
                    child: Scrollbar(
                      thumbVisibility: true,
                      radius: const Radius.circular(10),
                      child: _buildFloorsList(context),
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text("Close"),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildFloorsList(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: building.floorsList.length,
      itemBuilder: (context, index) {
        return FloorTile(
          building: building,
          floor: building.floorsList[index],
          provider: provider,
          addedByPhone: addedByPhone,
          addedById: addedById,
          addedByName: addedByName,
        );
      },
    );
  }
}


class FloorTile extends StatefulWidget {
  final dynamic building;
  final dynamic floor;
  final SalesManProvider provider;
  String addedById;
  String addedByName;
  String addedByPhone;

  FloorTile({
    super.key,
    required this.building,
    required this.floor,
    required this.provider,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  });

  @override
  State<FloorTile> createState() => _FloorTileState();
}

class _FloorTileState extends State<FloorTile> {
  @override
  Widget build(BuildContext context) {
    final isExpanded = widget.provider.isFloorExpanded(widget.building.name, widget.floor.name);

    return Column(
      children: [
        // Floor header (always visible)
        InkWell(
          onTap: (){
            setState(() {
              widget.provider.toggleFloor(widget.building.name, widget.floor.name);
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13.6),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.layers_outlined, color: blue3F9D),
                const SizedBox(width: 10),
                Text(
                  'Floor: ${widget.floor.name}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: blue3F9D,
                  ),
                ),
                const SizedBox(width: 20),
                Image.asset(
                  'assets/icons/water_bottle.png',
                  scale: 2.5,
                  color: blue3F9D,
                ),
                const SizedBox(width: 5),
                Text(
                  '${widget.floor.totalBottles}',
                  style: const TextStyle(
                    color: blue3F9D,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const Spacer(),
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: blue3F9D,
                  size: 30,
                ),
              ],
            ),
          ),
        ),
        // Enquiry list (visible when expanded)
        if (isExpanded)
          _buildEnquiriesList(context),
      ],
    );
  }

  Widget _buildEnquiriesList(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: widget.floor.enquiries.length,
      itemBuilder: (context, index) {
        final enquiry = widget.floor.enquiries[index];
        return Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: BMPendingOrderDetailCard(
            items: enquiry,
            addedByPhone: widget.addedByPhone,
            addedById: widget.addedById,
            addedByName: widget.addedByName,
            from: '',
            userJobRole: '',
          ),
        );
      },
    );
  }
}


class CustomerCard extends StatelessWidget {
  final CustomerModel customer;
  final String addedById;
  final String addedByName;
  final String addedByPhone;

  const CustomerCard({
    Key? key,
    required this.customer,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width * 0.8; // reduce width for alert

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 5.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Badge
          Container(
            margin: const EdgeInsets.only(bottom: 3),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xDBF3FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person_outline, size: 14, color: const Color(0x2C3F9D)),
                const SizedBox(width: 4),
                Text(
                  customer.customerCategory,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: Color(0x2C3F9D)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 3),

          // Building Name
          Container(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.corporate_fare_outlined, color: Colors.black, size: 14),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    customer.buildingName,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),

          // Main Card
          InkWell(
            onTap: () {
              callNext(
                BranchBuildingWiseCustomers(
                  enquiry: customer,
                  addedRegion: addedByName,
                ),
                context,
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8), // smaller padding
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 3, offset: const Offset(0, 1)),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Column (Room & Bottles)
                  Column(
                    children: [
                      Container(
                        height: 45, // smaller height
                        width: width / 6,
                        decoration: BoxDecoration(
                          color: blue8ED0,
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(8)),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              customer.roomNumber.isNotEmpty ? 'Room' : 'Floor',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white),
                            ),
                            Text(
                              customer.roomNumber,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        height: 22, // smaller height
                        width: width / 6,
                        decoration: BoxDecoration(
                          color: blue8ED0,
                          borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(8), bottomRight: Radius.circular(8)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/icons/water_bottle.png", scale: 4),
                            const SizedBox(width: 4),
                            Text("${customer.dsrBottles}", style: const TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 10),

                  // Right Column (Customer Info)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Name & Phone
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(customer.customerName, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                              const SizedBox(height: 3),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(customer.customerPhone, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                      Text(customer.customerId, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                    ],
                                  ),
                                  Text("${customer.customerPrice.toStringAsFixed(1)} AED",
                                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: blue3F9D)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Floor & Building Number
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.corporate_fare_outlined, color: Colors.black, size: 12),
                                  const SizedBox(width: 2),
                                  Text(customer.buildingNumber, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                                ],
                              ),
                            ),
                            if (customer.floor.isNotEmpty)
                              Container(
                                margin: const EdgeInsets.only(left: 6),
                                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: const Color.fromARGB(125, 244, 244, 245),
                                ),
                                child: Row(
                                  children: [
                                    Image.asset("assets/icons/stacks.png", scale: 5),
                                    const SizedBox(width: 2),
                                    Text(customer.floor, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class IconTextButton_Widget extends StatelessWidget {
  final String image;
  final String label;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? labelColor;
  final Color? iconColor;
  final bool selected;

  double? width;
  double? height;
  double? fontSize;
  double? borderRadius;
  double? scale;

  bool? isSelected;

  final Color? borderColor;

  IconTextButton_Widget({
    super.key,
    required this.image,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.labelColor,
    this.iconColor,
    this.selected = false,
    this.width,
    this.height,
    this.fontSize,
    this.borderRadius,
    this.scale,
    this.isSelected,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(borderRadius ?? 16),
      child: Container(
        padding: const EdgeInsets.only(left: 10,right: 10,top: 6,bottom: 6),
        decoration: BoxDecoration(
            color: backgroundColor,
            // color: isSelected! ? blue8ED0 : whiteFFFF ,
            borderRadius: BorderRadius.circular(borderRadius ?? 16),
            border: Border.all(color: borderColor ?? Colors.transparent)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              color: iconColor,
              scale: scale ?? 2,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(label,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: labelColor ?? whiteFFFF,
                        fontWeight: wt400,
                        fontSize: fontSize ?? font14),
                  )),
            ),
          ],
        ),
      ),
    );
  }
}


// class RouteDayDialog extends StatelessWidget {
//   final String regionName;
//   final String buildingId;
//   final String regionId;
//   const RouteDayDialog({Key? key, required this.regionName, required this.buildingId,required this.regionId}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<SalesManagerMainProvider>(context);
//     const Color blueTab = Color(0xFF008ED0);
//
//     return Dialog(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//             color: Color(0xffF4F4F4),
//             borderRadius: BorderRadius.circular(12)
//         ),
//         padding: const EdgeInsets.all(16),
//
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               'Change Day or Route',
//               style: GoogleFonts.poppins(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//             ),
//             const SizedBox(height: 16),
//
//             // Tab buttons with no space between them
//             Row(
//               children: [
//                 // Route tab button
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () {
//                       provider.setTab(true);
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       decoration: BoxDecoration(
//                           color: provider.isRouteTab ? blueTab : Colors.white,
//                           borderRadius: BorderRadius.circular(8)
//                       ),
//                       child: Center(
//                         child: Text(
//                           'Route',
//                           style: GoogleFonts.poppins(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: provider.isRouteTab ? Colors.white : Colors.black,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 sizedBoxWT10,
//                 // Day tab button
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () {
//                       provider.setTab(false);
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       decoration: BoxDecoration(
//                           color: !provider.isRouteTab ? blueTab : Colors.white,
//                           borderRadius: BorderRadius.circular(8)
//                       ),
//                       child: Center(
//                         child: Text(
//                           'Day',
//                           style: GoogleFonts.poppins(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                             color: !provider.isRouteTab ? Colors.white : Colors.black,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//
//             if (provider.isRouteTab)
//             // Route dropdown
//               CustomDropDownButton(
//                 items: provider.routeNumberChange,
//                 initialValue: provider.forChangeRoute,
//                 onChanged: (selected) {
//                   if (selected != null) {
//                     provider.forChangeRouteUpdate(selected);
//                   }
//                 },
//                 label: 'Select Route',
//                 title: 'Change to',
//                 textColor: black1111,
//               )
//             else
//             // Day dropdown - standard Flutter dropdown
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Change to',
//                     style: GoogleFonts.poppins(
//                       color: grey5454,
//                       fontSize: font13,
//                       fontWeight: wt400,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(15),
//                         color: Colors.white
//                     ),
//                     child: DropdownButtonHideUnderline(
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         value: provider.selectedDay,
//                         icon: const Icon(Icons.keyboard_arrow_down),
//                         style: GoogleFonts.poppins(
//                           fontSize: 14,
//                           color: Colors.black,
//                         ),
//                         onChanged: (String? value) {
//                           if (value != null) {
//                             provider.setDay(value);
//                           }
//                         },
//                         items: [
//                           'Monday',
//                           'Tuesday',
//                           'Wednesday',
//                           'Thursday',
//                           'Saturday',
//                           'Sunday'
//                         ].map<DropdownMenuItem<String>>((String value) {
//                           return DropdownMenuItem<String>(
//                             value: value,
//                             child: Text(value),
//                           );
//                         }).toList(),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//
//             const SizedBox(height: 24),
//
//             // Buttons
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () {
//                       Navigator.pop(context);
//                     },
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(32),
//                       ),
//                       side: const BorderSide(color: Color(0xff2C3F9D),),
//                     ),
//                     child: Text(
//                       'Cancel',
//                       style: GoogleFonts.poppins(
//                         color: Color(0xff2C3F9D),
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () async {
//                       try {
//                         final bool isRouteUpdate = provider.isRouteTab;
//                         if (!isRouteUpdate && provider.selectedDay == "Select Day") {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text('Please choose a day'),
//                               backgroundColor: Colors.red,
//                               duration: const Duration(seconds: 2),
//                             ),
//                           );
//                           return;
//                         }
//
//
//                         String valueToUpdate;
//
//                         if (isRouteUpdate) {
//
//                           if (provider.forChangeRoute == "Select Route") {
//
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text('Please choose a route'),
//                                 backgroundColor: Colors.red,
//                                 duration: const Duration(seconds: 2),
//                               ),
//                             );
//                             return;
//                           }
//                           valueToUpdate = provider.forChangeRoute;
//                         } else {
//
//                           valueToUpdate = provider.selectedDay;
//                         }
//
//
//                         await provider.updateRouteOrDay(
//                           buildingId: buildingId,
//                           isRouteUpdate: isRouteUpdate,
//                           newValue: valueToUpdate,
//                         );
//
//
//                         if (context.mounted) {
//                           String message = '';
//
//                           final bool isRouteChanged = provider.forChangeRoute != "Select Route";
//                           final bool isDayChanged = provider.selectedDay != "Select Day";
//
//                           if (isRouteChanged && isDayChanged) {
//                             message = 'Route and Day changed successfully';
//                           } else if (isRouteChanged) {
//                             message = 'Route changed successfully';
//                           } else if (isDayChanged) {
//                             message = 'Day changed successfully';
//                             // await provider.getCustomerCountsByRouteAndDay(regionId);
//
//                           }
//
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text(message),
//                               backgroundColor: Colors.green,
//                               duration: const Duration(seconds: 2),
//                             ),
//                           );
//
//                           provider.forChangeRouteUpdate("Select Route");
//                           provider.setDay("Select Day");
//                           provider.setTab(true);
//                           Navigator.pop(context);
//                         }
//
//
//                       } catch (e) {
//
//                         if (context.mounted) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text('error: $e'),
//                               backgroundColor: Colors.red,
//                               duration: const Duration(seconds: 2),
//                             ),
//                           );
//                         }
//                       }
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Color(0xff2C3F9D),
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(32),
//                       ),
//                     ),
//                     child: Text(
//                       'Submit',
//                       style: GoogleFonts.poppins(
//                         color: Colors.white,
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class RouteDayDialog extends StatelessWidget {
  final String regionName;
  final String buildingId;
  final String regionId;
  const RouteDayDialog({Key? key, required this.regionName, required this.buildingId, required this.regionId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<SalesManagerMainProvider>(context);
    const Color blueTab = Color(0xFF008ED0);
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        decoration: BoxDecoration(
            color: const Color(0xffF4F4F4),
            borderRadius: BorderRadius.circular(12)
        ),
        padding: const EdgeInsets.all(16),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Change Day or Route',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),

            // Tab buttons with no space between them
            Row(
              children: [
                // Route tab button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      provider.setTab(true);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                          color: provider.isRouteTab ? blueTab : Colors.white,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: Center(
                        child: Text(
                          'Route',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: provider.isRouteTab ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                sizedBoxWT10,
                // Day tab button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      provider.setTab(false);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                          color: !provider.isRouteTab ? blueTab : Colors.white,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: Center(
                        child: Text(
                          'Day',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: !provider.isRouteTab ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            if (provider.isRouteTab)
            // Route dropdown with hint
              CustomDropDownButton(
                items: provider.routeNumberChange.where((item) => item != "Select Route").toList(),
                initialValue: provider.forChangeRoute == "Select Route" ? null : provider.forChangeRoute,
                onChanged: (selected) {
                  if (selected != null) {
                    provider.forChangeRouteUpdate(selected);
                  }
                },
                label: 'Select Route',
                title: 'Change to',
                textColor: black1111,
              )
            else
            // Day dropdown with hint
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Change to',
                    style: GoogleFonts.poppins(
                      color: grey5454,
                      fontSize: font13,
                      fontWeight: wt400,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.white
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: provider.selectedDay == "Select Day" ? null : provider.selectedDay,
                        hint: Text(
                          'Select Day',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        icon: const Icon(Icons.keyboard_arrow_down),
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                        onChanged: (String? value) {
                          if (value != null) {
                            provider.setDay(value);
                          }
                        },
                        items: [
                          'Monday',
                          'Tuesday',
                          'Wednesday',
                          'Thursday',
                          'Saturday',
                          'Sunday'
                        ].map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 24),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                      side: const BorderSide(color: Color(0xff2C3F9D),),
                    ),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.poppins(
                        color: Color(0xff2C3F9D),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      try {
                        final bool isRouteUpdate = provider.isRouteTab;
                        if (!isRouteUpdate && (provider.selectedDay == null || provider.selectedDay == "Select Day")) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please choose a day'),
                              backgroundColor: Colors.red,
                              duration: const Duration(seconds: 2),
                            ),
                          );
                          return;
                        }


                        String valueToUpdate;

                        if (isRouteUpdate) {

                          if (provider.forChangeRoute == null || provider.forChangeRoute == "Select Route") {

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Please choose a route'),
                                backgroundColor: Colors.red,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                            return;
                          }
                          valueToUpdate = provider.forChangeRoute;
                        } else {

                          valueToUpdate = provider.selectedDay;
                        }


                        await provider.updateRouteOrDay(
                          buildingId: buildingId,
                          isRouteUpdate: isRouteUpdate,
                          newValue: valueToUpdate,
                        );


                        if (context.mounted) {
                          String message = '';

                          final bool isRouteChanged = provider.forChangeRoute != null && provider.forChangeRoute != "Select Route";
                          final bool isDayChanged = provider.selectedDay != null && provider.selectedDay != "Select Day";

                          if (isRouteChanged && isDayChanged) {
                            message = 'Route and Day changed successfully';
                          } else if (isRouteChanged) {
                            message = 'Route changed successfully';
                          } else if (isDayChanged) {
                            message = 'Day changed successfully';
                            // await provider.getCustomerCountsByRouteAndDay(regionId);

                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(message),
                              backgroundColor: Colors.green,
                              duration: const Duration(seconds: 2),
                            ),
                          );

                          provider.forChangeRouteUpdate("Select Route");
                          provider.setDay("Select Day");
                          provider.setTab(true);
                          Navigator.pop(context);
                        }


                      } catch (e) {

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('error: $e'),
                              backgroundColor: Colors.red,
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff2C3F9D),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                    ),
                    child: Text(
                      'Submit',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
class CustomDropDownButton extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final String? title;
  final Color? textColor;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;
  final String? selectedItem; // Add selectedItem property

  const CustomDropDownButton({
    super.key,
    required this.items,
    this.fontSize,
    this.label,
    this.title,
    this.textColor,
    this.fontWeight,
    this.initialValue,
    this.onChanged,
    this.titleAlignment,
    this.itemStyle,
    this.showPrefixIcon = false,
    this.width,
    this.borderColor,
    this.borderRadius,
    this.height,
    this.selectedItem
  });

  @override
  State<CustomDropDownButton> createState() => _CustomDropDownButtonState();
}

class _CustomDropDownButtonState extends State<CustomDropDownButton> {
  String? selectedBuilding;

  @override
  void initState() {
    super.initState();
    selectedBuilding = widget.selectedItem ??
        widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height: widget.height ?? 44,
          width: widget.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child:ButtonTheme(
            alignedDropdown: true,
            child: DropdownButtonFormField<String>(
              menuMaxHeight: 200,
              decoration: InputDecoration(
                prefixIcon: widget.showPrefixIcon
                    ? Image.asset('assets/icons/coupan.png', scale: 4)
                    : null,
                hintStyle: TextStyle(
                  color: grey9B9B,
                  fontSize: font14,
                  fontWeight: FontWeight.w400,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 15,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
                ),
              ),
              hint: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.label ?? "",
                  style: TextStyle(
                    color: widget.textColor ?? grey9B9B,
                    fontSize: widget.fontSize ?? font14,
                    fontWeight: widget.fontWeight ?? FontWeight.w400,
                  ),
                ),
              ),
              value: selectedBuilding,
              isExpanded: true,
              icon: const Icon(
                Icons.keyboard_arrow_down_outlined,
                color: Colors.black,
              ),
              iconSize: 24,
              style: widget.itemStyle ??
                  GoogleFonts.poppins(
                    textStyle: TextStyle(color: black0000, fontSize: font12),
                  ),
              onChanged: (String? newValue) {
                setState(() {
                  selectedBuilding = newValue; // Update selectedBuilding
                });
                if (widget.onChanged != null) {
                  widget.onChanged!(newValue); // Call onChanged callback
                }
              },
              items: widget.items.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              dropdownColor: whiteFFFF,
            ),
          ),
        ),
      ],
    );
  }
}

