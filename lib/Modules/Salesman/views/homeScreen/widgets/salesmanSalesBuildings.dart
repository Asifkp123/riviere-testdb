import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManProvider.dart';
import '../../../controllers/salesmanHomeScreenController.dart';
import '../views/shareToDriverScreen.dart/shareToDriverScreen.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BuildingWithFloorsCardList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  bool? isShareButtonHide;
  BuildingWithFloorsCardList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone, this.isShareButtonHide = true});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
      builder: (context56, provider,salesHomePro, child) {
        final buildingsData = provider.filterSalesBuildingsData;
        if (provider.isBuildingLoad) {
         return SizedBox(
           height: height/2,
           child: Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,)));
        }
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
            return BuildingTile(
              fromWhere: "BUILDINGS",
              building: building,
              provider: provider,
              addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
              isShareButtonHide: isShareButtonHide,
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
  bool? isShareButtonHide;

   BuildingTile({
    super.key,
    required this.building,
    required this.provider,
    required this.addedById,required this.addedByName,
     required this.addedByPhone,
     required this.fromWhere,
    this.isShareButtonHide = true,
  });

  @override
  Widget build(BuildContext context) {
    final isExpanded = provider.isBuildingExpanded(building.key);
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
            onTap: () => provider.toggleBuilding(building.key),            child: Padding(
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  "${building.buildingNumber} ${building.section.replaceFirst('Section ', '')} - ${building.name}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),

                            if (building.location.isNotEmpty) ...[
                              const SizedBox(width: 8),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.location_on_outlined,
                                      color: Colors.white70,
                                      size: 13,
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      building.location,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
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
                                    if(fromWhere=='BUILDINGS'&&salesmanHomePro.selectedStatusCategory=="Pending")
                                    Consumer<SalesManProvider>(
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
                                            if(!building.hasYesStatus||building.shareType!='FULL'){
                                              salesmanPro.collapseAllBuildings();
                                              callNext(ShareToDriverScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, building: building,from:'salesman'), context);
                                            }else{
                                              showSnackbar(context, "Already shared ");
                                            }
                                          },
                                        );
                                      }
                                    ),
                                    if(fromWhere=='BUILDINGS'&&(salesmanHomePro.selectedStatusCategory=="Completed"&&building.hasYesStatus))
                                    Consumer<SalesManProvider>(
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
            _buildFloorsList(context, building,addedById,addedByName,addedByPhone, isShareButtonHide??true),
        ],
      ),
    );
  }

  Widget _buildFloorsList(BuildContext context, dynamic building,String addedById,String addedByName,String addedByPhone, bool isShareButtonHide) {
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
          return FloorTile(
            building: building,
            floor: building.floorsList[index],
            provider: provider,
            addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
            isShareButtonHide: isShareButtonHide,
          );
        },
      ),
    );
  }
}
class FloorTile extends StatelessWidget {
  final dynamic building;
  final dynamic floor;
  final SalesManProvider provider;
  String addedById;
  String addedByName;
  String addedByPhone;
  bool? isShareButtonHide;

   FloorTile({
    super.key,
    required this.building,
    required this.floor,
    required this.provider,
    required this.addedById,required this.addedByName,required this.addedByPhone,
    this.isShareButtonHide = true,
  });

  @override
  Widget build(BuildContext context) {
    final isExpanded = provider.isFloorExpanded(
      "${building.buildingId}_${building.buildingNumber}",
      floor.name,
    );    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
      child: Column(
        children: [
          // Floor header (always visible)
          InkWell(
            onTap: () => provider.toggleFloor(
    "${building.buildingId}_${building.buildingNumber}",
              floor.name,
    ),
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
                    'Floor: ${floor.name}',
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
            _buildEnquiriesList(context,addedById,addedByName,addedByPhone,building, isShareButtonHide ?? true),
        ],
      ),
    );
  }

  Widget _buildEnquiriesList(BuildContext context,String addedById,String addedByName,String addedByPhone,dynamic building, bool isShareButtonHide) {
    // Use ListView.builder instead of generating all items at once
    final sortedEnquiries = List.from(floor.enquiries)
      ..sort((a, b) {
        final roomA = int.tryParse(a.roomNumber?.toString() ?? '0') ?? 0;
        final roomB = int.tryParse(b.roomNumber?.toString() ?? '0') ?? 0;
        return roomA.compareTo(roomB);
      });
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: floor.enquiries.length,
      itemBuilder: (context56, index) {
        return Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: PendingOrderDetailCard(items: sortedEnquiries[index],addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,from: '', userJobRole: '',building: building, isHideShareButton: isShareButtonHide),
        );
      },
    );
  }
}
