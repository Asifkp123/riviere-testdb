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
  BuildingWithFloorsCardList({Key? key,required this.addedById,required this.addedByName,required this.addedByPhone}) : super(key: key,);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Consumer<SalesManagerMainProvider>(
      builder: (context56, provider, child) {
        // if (provider.isBuildingLoad) {
        //   return Image.asset('assets/loading.gif', scale: 4.5,);
        // }
        return ListView.builder(
          cacheExtent: 500,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: provider.buildingNames.length,
          itemBuilder: (context, index) {
            final building = provider.buildingNames[index];
            return BuildingTile(
              fromWhere: "BUILDINGS",
              building: building,
              provider: provider,
              addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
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
    final isExpanded = provider.isBuildingExpanded(building.buildingName);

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
                              '${building.buildingNumber} -',
                              style: GoogleFonts.poppins(color: Colors.white, fontSize: 15, fontWeight: wt600),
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
                                IconTextButton_Widget(
                                  backgroundColor: whiteFFFF,
                                  borderRadius: 10,
                                  fontSize: 14,
                                  height: 31,
                                  width: 130,
                                  scale: 4,
                                  iconColor: blue3F9D,
                                  labelColor: blue3F9D,
                                  image: "assets/icons/shareDeliverIcon (2).png",
                                  label: 'Share to Driver',
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return  RouteDayDialog();
                                      },
                                    );
                                  },
                                ),
                                const SizedBox(width: 8),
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
                                    "${customer.customerPrice.toStringAsFixed(1)} AED",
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

class RouteDayDialog extends StatelessWidget {
  const RouteDayDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesManagerMainProvider>(context);
    const Color blueTab = Color(0xFF008ED0);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xffF4F4F4),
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
                        // border: Border.all(
                        //   color: provider.isRouteTab ? blueTab : Colors.grey.shade300,
                        // ),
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

            // Change to label
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Change to',
                style: GoogleFonts.poppins(
                  color: Colors.grey[700],
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: DropdownButtonHideUnderline(
                child: provider.isRouteTab
                    ? // Route dropdown
                DropdownButton<String>(
                  value: provider.selectedRouteForChange,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  items: provider.assignedRoutesForReport.map((String route) {
                    return DropdownMenuItem<String>(
                      value: route,
                      child: Text(
                        route,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      provider.setRoute(newValue);
                    }
                  },
                )
                    : // Day dropdown
                DropdownButton<String>(
                  value: provider.selectedDay,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  items: provider.days.map((String day) {
                    return DropdownMenuItem<String>(
                      value: day,
                      child: Text(
                        day,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      provider.setDay(newValue);
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Buttons
            Row(
              children: [
                // Cancel button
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
                      side: const BorderSide( color:  Color(0xff2C3F9D),),
                    ),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.poppins(
                        color:  Color(0xff2C3F9D),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Submit button
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:  Color(0xff2C3F9D),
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
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// class PendingOrderDetailCard extends StatelessWidget {
//   EnquiryModel items;
//   final List<String>? ordersCount;
//   final String? customerName;
//   final bool isFromSalesmanRoute;
//   String addedById;
//   String addedByName;
//   String addedByPhone;
//   PendingOrderDetailCard({super.key, this.ordersCount,this.customerName,this.isFromSalesmanRoute = false,required this.items,required this.addedById,required this.addedByName,required this.addedByPhone});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
//         builder: (context12,salesmanPro,salesmanHomePro,child) {
//           return InkWell(
//             onTap: () async {
//               if (salesmanPro.customerDetailsLoading) {
//                 showCustomSnackBar(context);
//                 return;
//               }
//               salesmanPro.customerDetailsLoader(true);
//               salesmanPro.toggleDismiss();
//
//               try {
//                 switch (salesmanHomePro.selectedStatusCategory) {
//                   case "Pending":
//                     salesmanPro.toggleDismiss();
//                     salesmanPro.clearExtraAgreementControllers();
//                     salesmanPro.clearReturnControllers();
//                     salesmanPro.clearLostControllers();
//                     salesmanPro.clearCancelAgreement();
//                     salesmanPro.clearSaleDetailsControllers();
//                     salesmanPro.notifyAgreementPdf(false);
//                     var customerDetailsModel = await salesmanPro.getCustomerDetails(items.customerId);
//                     if (customerDetailsModel != null) {
//                       salesmanPro.showOtherProducts(customerDetailsModel);
//                       salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
//                       salesmanPro.notifySalesShowCount(customerDetailsModel);
//
//                       callNext(
//                         SalesDetailsScreen(
//                           customerData: customerDetailsModel,
//                           addedByPhone: addedByPhone,
//                           addedById: addedById,
//                           addedByName: addedByName, fromWhere: 'SALES', phoneOrderId: '', userDesignation: '',
//                         ),
//                         context,
//                       );
//                     }
//                     else {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(content: Text('Customer details not found')),
//                       );
//                     }
//                     break;
//                   case "Completed":
//                     await salesmanPro.fetchSalesCompletedDetails(context, items.customerId, addedByPhone, addedById, addedByName,);
//                     break;
//                   case "Cancelled":
//                     await salesmanPro.fetchCustomerAndCancelledDetails(context, items.customerId, addedByPhone, addedById, addedByName,);
//                     break;
//                   default:
//                     break;
//                 }
//               } finally {
//                 salesmanPro.customerDetailsLoader(false); // Ensure loader resets
//               }
//             },
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(15),
//                 color: whiteFFFF,
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       // Left Section: Customer Category
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 8),
//                         decoration: BoxDecoration(
//                           color: blueF3FF,
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Row(
//                           children: [
//                             const Icon(
//                               CupertinoIcons.person,
//                               color: blue3F9D,
//                               size: 13,
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
//                               child: Text_Widget(
//                                 text: items.customerCategory,
//                                 fontSize: font11,
//                                 color: blue3F9D,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       // Right Section: Icons Row
//                       Expanded(
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.end,
//                           children: [
//
//                             if (items.recentlyAdded == "YES")
//                               const Icon(
//                                 Icons.circle,
//                                 size: 13.5,
//                                 color: greenCF08,
//                               ),
//                             if (items.dndStatus == "YES")
//                               const Icon(
//                                 Icons.remove_circle,
//                                 size: 13.5,
//                                 color: red30000,
//                               ),
//
//                             if (items.vacationStatus == "YES")
//                               CircleAvatar(
//                                 radius: 6,
//                                 backgroundColor: yellowD200,
//                                 child: Center(
//                                   child: Image.asset(
//                                     'assets/icons/markVacation_Img.png',
//                                     color: whiteFFFF,
//                                     fit: BoxFit.cover,
//                                     scale: 6,
//                                   ),
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: [
//                           const Icon(
//                             Icons.corporate_fare_outlined,
//                             color: black0000,
//                             size: 24,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(left: 8),
//                             child: SizedBox(
//                               width: width*.76,
//                               child: Text_Widget(
//                                 text: items.buildingName,
//                                 fontSize: font14,
//                                 fontweight: wt500,
//                               ),
//                             ),
//                           )
//                         ],
//                       ),
//
//                     ],
//                   ),
//                   CustomerCardWidget(items: items,
//                   )
//                 ],
//               ),
//             ),
//           );
//         }
//     );
//   }
// }