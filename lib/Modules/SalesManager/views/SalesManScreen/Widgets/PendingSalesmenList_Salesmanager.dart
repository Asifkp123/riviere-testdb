import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/phone_orders_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../Salesman/views/homeScreen/views/shareToDriverScreen.dart/shareToDriverScreen.dart';
import '../../../../Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';

class PendingSalesmenList_Salesmanager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userJobRole;
  String addedRegion;
   PendingSalesmenList_Salesmanager({super.key,required this.addedById,required this.addedByName,
     required this.addedByPhone, required this.userJobRole,required this.addedRegion});

  @override
  Widget build(BuildContext context) {

    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    return Column(
      children: [

        SizedBox(
          width: width / 1.08,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    const Icon(
                      Icons.corporate_fare_outlined,
                      size: 12,
                      color: black0000,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: 'Building',
                      fontSize: font12,
                      color: grey8181,
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
                    const Image(
                      image: AssetImage('assets/icons/stackIcon.png'),
                      width: 12,
                      color: black0000,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: 'floor',
                      fontSize: font12,
                      color: grey8181,
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
                    const Icon(
                      Icons.circle,
                      size: 12,
                      color: greenCF08,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: 'New',
                      fontSize: font12,
                      color: grey8181,
                    ),
                  ],
                ),
              ),
              SizedBox(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.remove_circle,
                        size: 12,
                        color: red30000,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: 'DND',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  )),
              sizedBoxWT10,
              // Stack(
              //   clipBehavior: Clip.none,
              //   children: [
              //     Consumer<SalesManagerMainProvider>(
              //         builder: (context, value, child) {
              //         return InkWell(
              //           onTap: () {
              //             value.fetchPhoneOrdersForSalesManagerByRoute(addedRegion,'PENDING',addedById);
              //             Navigator.push(
              //                 context,
              //                 MaterialPageRoute(
              //                   builder: (context) => PhoneOrdersScreen(route: addedRegion,userPhone: addedByPhone,userDesignation: 'SALESMAN',userId: addedById,userName: addedByName,from:'Salesman',whereFrom: '',),
              //                 ));
              //           },
              //           child: Container(
              //             padding: EdgeInsets.symmetric(
              //                 horizontal: 7, vertical: 8),
              //             decoration: BoxDecoration(
              //               color: blue8ED0,
              //               borderRadius: BorderRadius.circular(22),
              //             ),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               crossAxisAlignment: CrossAxisAlignment.center,
              //               children: [
              //                 Image.asset("assets/icons/order.png", scale: 2),
              //                 sizedBoxWT5,
              //                 Text_Widget(
              //                   text: "Phone Orders",
              //                   fontSize: 13,
              //                   color: Colors.white,
              //                 ),
              //               ],
              //             ),
              //           ),
              //         );
              //       }
              //     ),
              //     Positioned(
              //       top: -6,
              //       right: 0,
              //       child: CircleAvatar(
              //         radius: 9,
              //         backgroundColor: Colors.red,
              //         child: Text(
              //           "3",
              //           style: TextStyle(
              //             color: Colors.white,
              //             fontSize: 12,
              //             fontWeight: FontWeight.w400,
              //           ),
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
            sizedBoxHT18,

            Consumer2<SalesManagerMainProvider,SalesmenHomescreenProvider>(
            builder: (context56, provider,salesHomePro, child) {
    if (provider.isBuildingLoad) {
    return Image.asset('assets/loading.gif', scale: 4.5,);
    }
    final buildingsData = provider.filterSalesBuildingsSMData;
    if (buildingsData == null || buildingsData.buildings.isEmpty) {
    return SizedBox(
    height: height/2,
    child:salesHomePro.selectedStatusCategory=="Pending"? Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    CircleAvatar(
    backgroundColor: Colors.white,
    radius: 32,
    child: Image.asset("assets/images/Vector (5).png",scale: 4,),
    ),
    sizedBoxHT10,
    const Text_Widget(text: "No Orders Pending!", fontSize: 13,fontweight: FontWeight.w500,),
    sizedBoxHT5,
    const Text_Widget(text: "All orders have been successfully completed", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
    sizedBoxHT15,
    ],
    ):
    salesHomePro.selectedStatusCategory=="Completed"?
    Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    // Image.asset("assets/images/no-data.png",scale: 8,),
    sizedBoxHT10,
    const Text_Widget(text: "No Orders Completed!", fontSize: 13,fontweight: FontWeight.w500,),
    sizedBoxHT5,
    const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
    sizedBoxHT15,
    ],
    ):
    Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    // CircleAvatar(
    //   backgroundColor: Colors.white,
    //   radius: 32,
    //   child: Image.asset("assets/images/Vector (5).png",scale: 4,),
    // ),
    sizedBoxHT10,
    const Text_Widget(text: "No Orders Cancelled!", fontSize: 13,fontweight: FontWeight.w500,),
    sizedBoxHT5,
    sizedBoxHT15,
    ],
    ),
    );
    }

    final buildingsList = buildingsData.buildingsList;
    return ListView.builder(
    cacheExtent: 500,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: buildingsList.length,
    itemBuilder: (context, index) {
    final building = buildingsList[index];
    return BuildingTileForSm(
    fromWhere: "BUILDINGS",
    building: building,
    provider: provider,
    addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userJobRole: userJobRole,
    );
    },
    );
    },
    )],);
  }
}
class BuildingTileForSm extends StatelessWidget {
  final dynamic building;
  final SalesManagerMainProvider provider;
  String addedById;
  String addedByName;
  String addedByPhone;
  String userJobRole;
  String fromWhere;

  BuildingTileForSm({
    super.key,
    required this.building,
    required this.provider,
    required this.addedById,required this.addedByName,
    required this.addedByPhone,
    required this.userJobRole,
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
    final isExpanded = provider.isBuildingExpanded(building.customerName);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7),
      width: double.infinity,
      decoration: BoxDecoration(
        color: blue3F9D,
        borderRadius: BorderRadius.circular(20),
        // Pre-load this image in your app initialization
        image: const DecorationImage(
          image: AssetImage("assets/deliverInfoCardBgImage.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          // Building header (always visible)
          InkWell(
            onTap: () => provider.toggleBuilding(building.customerName),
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
                                building.customerName,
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
                            Consumer<SalesmenHomescreenProvider>(
                                builder: (context23,salesmanHomePro,child) {
                                  return Row(
                                    children: [
                                      if(fromWhere=='BUILDINGS'&&(salesmanHomePro.selectedStatusCategory=="Pending"&&building.hasYesStatus))
                                        Consumer<SalesManagerMainProvider>(
                                            builder: (context23,salesmanPro,child) {
                                              return IconTextButton_Widget(
                                                backgroundColor:building.hasYesStatus?orange9500:whiteFFFF,
                                                borderRadius: 10,
                                                fontSize: 14,
                                                height: 31,
                                                width: 130,
                                                scale: 4,
                                                iconColor:building.hasYesStatus?whiteFFFF:blue3F9D,
                                                labelColor:building.hasYesStatus?whiteFFFF:blue3F9D,
                                                image: "assets/icons/shareDeliverIcon (2).png",
                                                label: 'Share to Driver',
                                                onPressed: () {
                                                  if(!building.hasYesStatus){
                                                    salesmanPro.collapseAllBuildings();
                                                    callNext(ShareToDriverScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, building: building,from:'salesmanager'), context);
                                                  }else{
                                                    showSnackbar(context, "Already shared ");
                                                  }
                                                },
                                              );
                                            }
                                        ),
                                      if(fromWhere=='BUILDINGS'&&(salesmanHomePro.selectedStatusCategory=="Completed"&&building.hasYesStatus))
                                        Consumer<SalesManagerMainProvider>(
                                            builder: (context23,salesmanPro,child) {
                                              return IconTextButton_Widget(
                                                backgroundColor:whiteFFFF,
                                                borderRadius: 10,
                                                fontSize: 14,
                                                height: 31,
                                                width: 130,
                                                scale: 4,
                                                iconColor:green00A82A,
                                                labelColor:green00A82A,
                                                image: "assets/icons/shareDeliverIcon (2).png",
                                                label: 'Shared to Driver',
                                                onPressed: () {
                                                },
                                              );
                                            }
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
                                  );
                                }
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
            _buildFloorsList(context, building,addedById,addedByName,addedByPhone,userJobRole),
        ],
      ),
    );
  }

  Widget _buildFloorsList(BuildContext context, dynamic building,String addedById,String addedByName,String addedByPhone,String userJobRole) {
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
        itemCount: building.floorsList.length,
        itemBuilder: (context56, index) {
          return FloorTileForSm(
            building: building,
            floor: building.floorsList[index],
            provider: provider,
            addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userJobRole: userJobRole,
          );
        },
      ),
    );
  }
}
class FloorTileForSm extends StatelessWidget {
  final dynamic building;
  final dynamic floor;
  final SalesManagerMainProvider provider;
  String addedById;
  String addedByName;
  String addedByPhone;
  String userJobRole;

  FloorTileForSm({
    super.key,
    required this.building,
    required this.floor,
    required this.provider,
    required this.addedById,required this.addedByName,required this.addedByPhone,required this.userJobRole
  });

  @override
  Widget build(BuildContext context) {
     log("Buidling : ${building}");
    final isExpanded = provider.isFloorExpanded(building.customerName, floor.customerName);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
      child: Column(
        children: [
          // Floor header (always visible)
          InkWell(
            onTap: () => provider.toggleFloor(building.customerName, floor.customerName),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13.6),
                // Simplified shadow - less intensive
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
                    'Floor: ${floor.customerName}',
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
                    '${floor.totalBottles}',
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
            _buildEnquiriesList(context,addedById,addedByName,addedByPhone,userJobRole, building),
        ],
      ),
    );
  }

  Widget _buildEnquiriesList(BuildContext context,String addedById,String addedByName,String addedByPhone,String userJobRole, dynamic building) {
    // Use ListView.builder instead of generating all items at once
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: floor.enquiries.length,
      itemBuilder: (context56, index) {
        return Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: PendingOrderDetailCard(items: floor.enquiries[index],addedByPhone: addedByPhone,
              addedById: addedById,addedByName: addedByName,from:'salesmanager',userJobRole: userJobRole,building: building,),
        );
      },
    );
  }
}
