import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../../Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../modelsScreen/percentage_Model.dart';
import '../homeScreen.dart/newEnqueryCustomerDetailScreen.dart';
import '../salesExecutiveScreen/customerDetailScreenForSalesExective.dart';
import 'newBuidingCustomerDetails.dart';


class BuildingWithFloorsCardList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String region;
  String regionId;
  String fromWhere;
  BuildingWithFloorsCardList({Key? key,required this.addedById,required this.addedByName,
    required this.addedByPhone,required this.region,required this.regionId,required this.fromWhere,}) : super(key: key,);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Consumer<SalesManagerMainProvider>(
      builder: (context56, provider, child) {
        // if (provider.isBuildingLoad) {
        //   return Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,);
        // }
        print( provider.buildingNames.length.toString()+' JKRRKFRF '+region);
        return ListView.builder(
          cacheExtent: 500,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: provider.buildingNames.length,
          itemBuilder: (context, index) {
            final building = provider.buildingNames[index];
            return BuildingTile(
              fromLogin: fromWhere,
              fromWhere: "BUILDINGS",
              building: building,
              provider: provider,
              addedByPhone: addedByPhone,addedById: addedById,
              addedByName: addedByName,region: region,buildingId:building.buildingId,regionId: regionId,

            );
          },
        );
      },
    );
  }
}

class BuildingTile extends StatelessWidget {
  final CustomerModel building;
  final SalesManagerMainProvider provider;
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;
  String region;
  String buildingId;
  String regionId;
  String fromLogin;

  BuildingTile({
    super.key,
    required this.building,
    required this.provider,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.fromWhere,
    required this.region,
    required this.buildingId,
    required this.regionId,
    required this.fromLogin,
  });

  @override
  Widget build(BuildContext context) {
    final isExpanded = provider.isBuildingExpanded(building.buildingName);

    return Consumer<SalesManagerMainProvider>(
      builder: (context1,value,child) {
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
              InkWell(
                onTap: () => provider.toggleBuilding(building.buildingName),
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
                            Row(
                              children: [
                                Text(
                                  // "${building.routeNumber} ${building.section.replaceFirst('Section ', '')} - "+building.name,
                                  "${building.routeNumber} ${building.section.replaceFirst('Section ', '')}",
                                  style: const TextStyle(color: Colors.white, fontSize: 14),
                                ),
                                sizedBoxWT10,
                                Expanded(
                                  child: Text(
                                    building.buildingName,
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: wt600,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),

                              ],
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
                                    // Total dsr
                                    Text(
                                      "${provider.getTotalDSRBottlesForBuilding(building.buildingId)}",
                                      style: GoogleFonts.poppins(color: Colors.white, fontSize: 15, fontWeight: wt600),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Visibility(visible: fromLogin!='BRANCH_MANAGER',
                                      child: IconTextButton_Widget(
                                        backgroundColor: whiteFFFF,
                                        borderRadius: 10,
                                        fontSize: 12,
                                        height: 31,
                                        width: 130,
                                        scale: 4,
                                        iconColor: blue3F9D,
                                        labelColor: blue3F9D,
                                        image: "assets/icons/shareDeliverIcon (2).png",
                                        label: 'Change Day or Route ',
                                        onPressed: () {
                                          print("rrrrrrrrrrrrrrrrrr : $regionId");
                                          value.clearChangeRoute();
                                          value.getRouteNumbersForChange(regionId);
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return  RouteDayDialog(regionName: region,buildingId: buildingId,regionId: regionId,);
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 5),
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
              if (isExpanded)
                _buildFloorsList(context, building, addedById, addedByName, addedByPhone),
            ],
          ),
        );
      }
    );
  }



  Widget _buildFloorsList(BuildContext context, CustomerModel building,
      String addedById, String addedByName, String addedByPhone) {
    // Get the floors for this building using our provider method
    List<FloorModel> floorsList = provider.getFloorsList(building.buildingId);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),

      ),
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: floorsList.length,
        itemBuilder: (context56, index) {
          return FloorTile(
            building: building,
            floor: floorsList[index],
            provider: provider,
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName,
          );
        },
      ),
    );
  }
}

class FloorTile extends StatelessWidget {
  final CustomerModel building;
  final FloorModel floor;
  final SalesManagerMainProvider provider;
  final String addedById;
  final String addedByName;
  final String addedByPhone;

  const FloorTile({
    Key? key,
    required this.building,
    required this.floor,
    required this.provider,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isExpanded = provider.isFloorExpanded(floor.name, addedById);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Floor header
          InkWell(
            onTap: () => provider.toggleFloor(floor.name, addedById),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.layers_outlined,
                    color: blue3F9D,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Floor ${floor.name}",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: blue3F9D,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Image.asset(
                        "assets/icons/water_bottle.png",
                        scale: 3.5,
                        color: blue3F9D,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "${floor.dsrBottles}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: blue3F9D,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Icon(
                        isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        color: Colors.black54,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          if (isExpanded)
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: floor.customers.length,
              itemBuilder: (context, index) {
                CustomerModel customer = floor.customers[index];
                return InkWell(
                  onTap: (){


                  },
                  child: CustomerCard(
                    customer: customer,
                    addedById: addedById,
                    addedByName: addedByName,
                    addedByPhone: addedByPhone,
                  ),
                );
              },
            ),
        ],
      ),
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
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.only(top: 10.0, left: 10.0, right: 5.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            margin: const EdgeInsets.only(bottom: 5),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xDBF3FF).withOpacity(1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.person_outline,
                  size: 16,
                  color:  Color(0x2C3F9D).withOpacity(1),
                ),
                SizedBox(width: 6),
                Text(
                  customer.customerCategory,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color:  Color(0x2C3F9D).withOpacity(1),
                  ),
                ),
              ],
            ),
          ),
          sizedBoxHT5,
          Container(
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              // color: Color.fromARGB(125, 244, 244, 245),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.corporate_fare_outlined,
                  color: Colors.black,
                  size: 17,
                ),
                 SizedBox(width: 10),
                Text(
                  customer.buildingName,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),


          // Existing Customer Card
          InkWell(

    onTap: () {
      callNext(
        NewBuildingCustomerDetailScreen(
          enquiry: customer,
          addedRegion: addedByName,
        ),
        context,
      );

            },
            // Keep all the existing code below this point
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              // Your existing Row and the rest of the UI code remains unchanged
              child: Row(
                // All existing code here remains unchanged
                // ...
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left side with room number and bottles
                  Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 60,
                            width: width / 5.5,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10),
                              ),
                              color: blue8ED0,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  customer.roomNumber.isNotEmpty ? 'Room' : 'Floor',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  customer.roomNumber,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: -2,
                            left: 20,
                            right: 20,
                            child: Container(
                              height: 4,
                              width: 15,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(2),
                                  bottomRight: Radius.circular(2),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Stack(
                        children: [
                          Container(
                            height: 28,
                            width: width / 5.5,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                              ),
                              color: blue8ED0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/water_bottle.png",
                                  scale: 3.5,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  "${customer.dsrBottles}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            bottom: -2,
                            left: 15,
                            right: 15,
                            child: Container(
                              height: 4,
                              width: 20,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(2),
                                  topRight: Radius.circular(2),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(width: 14),

                  // Customer information
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                customer.customerName,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        customer.customerPhone,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: grey5A5A,
                                        ),
                                      ),
                                      Text(
                                        customer.customerId,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: grey5A5A,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "${customer.customerPrice.toStringAsFixed(2)} AED",
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                      color: blue3F9D,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 13),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.corporate_fare_outlined,
                                    color: Colors.black,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    customer.buildingNumber,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (customer.floor.isNotEmpty)
                              Container(
                                margin: const EdgeInsets.only(left: 10),
                                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color.fromARGB(125, 244, 244, 245),
                                ),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/stacks.png",
                                      scale: 4,
                                    ),
                                    const SizedBox(width: 2),
                                    Text(
                                      customer.floor,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            // const SizedBox(width: 10),
                            // Container(
                            //   constraints: const BoxConstraints(maxWidth: 100),
                            //   padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                            //   decoration: BoxDecoration(
                            //     borderRadius: BorderRadius.circular(12),
                            //     color: const Color.fromARGB(125, 244, 244, 245),
                            //   ),
                            //   child: Row(
                            //     mainAxisSize: MainAxisSize.min,
                            //     children: [
                            //       const Text(
                            //         'Route ',
                            //         style: TextStyle(
                            //           fontSize: 14,
                            //           fontWeight: FontWeight.w500,
                            //         ),
                            //       ),
                            //       Flexible(
                            //         child: Text(
                            //           customer.routeNumber,
                            //           style: const TextStyle(
                            //             fontSize: 14,
                            //             fontWeight: FontWeight.w500,
                            //           ),
                            //           overflow: TextOverflow.ellipsis,
                            //           softWrap: false,
                            //         ),
                            //       ),
                            //     ],
                            //   ),
                            // ),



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

