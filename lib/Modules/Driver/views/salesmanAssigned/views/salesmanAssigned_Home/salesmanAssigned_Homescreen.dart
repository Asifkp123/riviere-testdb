// ignore: file_names

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Widgets/HomeTabBars.dart';
import 'package:riviere/Modules/Driver/expandedModeCancelledList.dart';
import 'package:riviere/Modules/Driver/expandedModeCompletedListForDriver.dart';
import 'package:riviere/Modules/Driver/expandedModependingListForDriver.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../../Salesman/views/homeScreen/widgets/customTabBar.dart';
import '../../../../../Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import '../../../../../Salesman/views/homeScreen/widgets/salesmanSalesBuildings.dart';
import '../../../../Provider/Driver_provider.dart';
import '../../../../Provider/saleReportScreenController_Driver.dart';
import '../reportScreen/reportsScreen_ForDriver.dart';

class SalesmanAssignedHomeScreen extends StatelessWidget {
  String userId;
  String userName;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
   SalesmanAssignedHomeScreen({super.key,required this.userId,required this.userName,
     required this.userPhone,required this.userRouteNumber,required this.userRegionId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var isWeb=width>600;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer2<MainProvider,DriverProvider>(
            builder: (context58, val,driverPro, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT10,
                CustomTabBarHome(
                  onCategorySelected: (category) {
                    val.setSelectedSalesmanCategory(category);
                    driverPro.clearSharedDataCt();
                  }, userRouteNumber: userRouteNumber, userRegionId: userRegionId,
                ),
                sizedBoxHT15,
                SizedBox(
                  height: 45,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 9,
                        child: Consumer<DriverProvider>(
                          builder: (context34,driverPro,child) {
                            return SearchBar_Widget(
                              controller: driverPro.searchSharedDataCt,
                              label: 'Search',
                              length: width / 1.6,
                              onChanged: (text){
                                driverPro.searchSharedCustomerOrBuildings(text);
                              },
                            );
                          }
                        ),
                      ),
                      sizedBoxWT5,
                      Consumer<DriverProvider>(
                        builder: (context, driverPro, child) {
                          return GestureDetector(
                            onTap: () {
                              driverPro.isLocationSearch = !driverPro.isLocationSearch;
                              driverPro.notifyListeners();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: driverPro.isLocationSearch ? Colors.blue : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.location_on,
                                color: driverPro.isLocationSearch ? Colors.white : Colors.grey,
                              ),
                            ),
                          );
                        },
                      ),

                      sizedBoxWT5,
                      Expanded(
                        flex: 5,
                        child: Consumer3<DriverProvider,SaleReportScreenProvider,MainProvider>(
                            builder: (context34,driverPro,salesReportPro,mainPro,child) {
                              return InkWell(
                              onTap: () {
                                driverPro.fetchCreditAmount();
                                driverPro.fetchDailyClosingStatus();
                                driverPro.fetchAccountClosingStatus();
                                driverPro.clearSharedDataCt();
                                salesReportPro.setSalesDashboardDateDefault();
                                mainPro.updateString('Dashboard');
                                DateTime day=DateTime.now();
                                DateTime firstDate = DateTime(day.year, day.month, day.day);
                                DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                                salesReportPro.setDashboardDate(day);
                                salesReportPro.fetchDashboardReportForSalesman(userId,firstDate,endDate);
                                driverPro.getExcessShortageDataForSalesReport();
                               callNext(ReportScreenForDriver(userId: userId,), context);
                              },
                              child: Container(
                                height: 45,
                                padding:  EdgeInsets.symmetric(
                                    horizontal: 10, vertical: isWeb?10:14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: blue8ED0,
                                ),
                                child: FittedBox(
                                  child: Row(
                                    children: [
                                      Image.asset("assets/icons/inventory_Icon.png",
                                          scale: 3),
                                      sizedBoxWT8,
                                       const Text_Widget(
                                        text: "Sales Report",
                                        fontSize: 13,
                                        fontweight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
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
                    sizedBoxWT5,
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
                    sizedBoxWT5,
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
                    sizedBoxWT5,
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
                    sizedBoxWT5,
                    const Image(
                      image: AssetImage('assets/petBottles/petBottleCustomerIcon.png'),
                      width: 13,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: 'PET',
                      fontSize: font12,
                      color: grey8181,
                    ),
                    sizedBoxWT5,
                  ],
                ),
                sizedBoxHT28,
                Consumer2<DriverProvider,MainProvider>(
                builder: (context56, driverPro,mainPro,child) {
                  if (driverPro.isBuildingLoad) {
                    return Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,);
                  }
                  final buildingsData = driverPro.filterSharedBuildingsData;
                  if (buildingsData == null || buildingsData.buildings.isEmpty) {
                    return SizedBox(
                      height: height/2,
                      child:mainPro.selectedSalesmanCategory=="Pending"? Column(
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
                      mainPro.selectedSalesmanCategory=="Completed"?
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
                      return SharedBuildingTile(
                        fromWhere: "SHARED",
                        building: building,
                        provider: driverPro,
                        addedByPhone: userPhone,addedById: userId,addedByName: userName,
                      );
                    },
                  );
                },
              ),

              ],
            ),
          );
        }),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category,BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    switch (category) {
      case "Pending":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return expandedModependingListForDriver(addedByPhone: userPhone,addedById: userId,addedByName: userName,);
            // return SalesmanAssignedOrderDetails(
            //   isCancelled: false,
            // );
          },
        );


      case "Completed":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return expandedModeCompletedListForDriver(addedByPhone: userPhone,addedById: userId,addedByName: userName,);
            // return const Padding(
            //   padding: EdgeInsets.only(bottom: 10),
            //   child: SalesmanAssignedOrderDetails(
            //     isCancelled: false,
            //   ),
            // );
          },
        );
      case "Cancelled":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return expandedModeCancelledList(addedByName: userName,addedByPhone: userPhone,addedById: userId,);
            // return const Padding(
            //   padding: EdgeInsets.only(bottom: 10),
            //   child: SalesmanAssignedOrderDetails(
            //     isCancelled: true,
            //   ),
            // );
          },
        );
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}

class SharedBuildingTile extends StatelessWidget {
  final dynamic building;
  final DriverProvider provider;
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;

  SharedBuildingTile({
    super.key,
    required this.building,
    required this.provider,
    required this.addedById,required this.addedByName,
    required this.addedByPhone,
    required this.fromWhere,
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
            onTap: (){
              provider.toggleBuilding(building.key);
              // provider.toggleBuilding(building.name);
            },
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    Text(
                                      "${building.buildingNumber} -",
                                      style: const TextStyle(color: Colors.white, fontSize: 14),
                                    ),
                                    sizedBoxWT10,
                                    Text(
                                      building.name,
                                      style: const TextStyle(color: Colors.white, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (building.location.isNotEmpty) ...[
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
                                      ),]),
                              )],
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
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
            _buildFloorsList(context, building,addedById,addedByName,addedByPhone),
        ],
      ),
    );
  }

  Widget _buildFloorsList(BuildContext context, dynamic building,String addedById,String addedByName,String addedByPhone) {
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
          return SharedFloorTile(
            building: building,
            floor: building.floorsList[index],
            provider: provider,
            addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
          );
        },
      ),
    );
  }
}
class SharedFloorTile extends StatelessWidget {
  final dynamic building;
  final dynamic floor;
  final DriverProvider provider;
  String addedById;
  String addedByName;
  String addedByPhone;

  SharedFloorTile({
    super.key,
    required this.building,
    required this.floor,
    required this.provider,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });

  @override
  Widget build(BuildContext context) {
    final isExpanded = provider.isFloorExpanded(building.key, floor.name);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
      child: Column(
        children: [
          // Floor header (always visible)
          InkWell(
            onTap: () => provider.toggleFloor(building.key, floor.name),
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
            _buildDriverEnquiriesList(context,addedById,addedByName,addedByPhone),
        ],
      ),
    );
  }

  Widget _buildDriverEnquiriesList(BuildContext context,String addedById,String addedByName,String addedByPhone) {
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
          child: PendingOrderDetailForDriver(items: sortedEnquiries[index],addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userDesignation: '', userJobRole: '',),
        );
      },
    );
  }
}
