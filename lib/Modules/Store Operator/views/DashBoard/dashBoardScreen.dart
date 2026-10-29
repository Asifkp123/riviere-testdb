import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/DashBoard/routeTable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';
import '../../../store manager (Web)/views/Stock Transfer/transfer_storeweb.dart';
import '../../Provider/damageController.dart';
import '../../modals/class.dart';
import '../DamageReport/DamageReportScreenForStoreOperator.dart';


class dashBoardScreen extends StatelessWidget {
  String regionId;
  dashBoardScreen({super.key,required this.regionId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    String effectiveRegion = regionId;
    if (effectiveRegion.isEmpty) {
      try {
        final db = Provider.of<DbProviderForStoreOperator>(context, listen: false);
        if (db.currentStaffDetails?.staffRegionId != null &&
            db.currentStaffDetails!.staffRegionId.isNotEmpty) {
          effectiveRegion = db.currentStaffDetails!.staffRegionId;
        }
      } catch (_) {}
      if (effectiveRegion.isEmpty) {
        try {
          final sm = Provider.of<StoreManagerWebProvider>(context, listen: false);
          if (sm.currentStaffDetails?.staffRegionId != null &&
              sm.currentStaffDetails!.staffRegionId.isNotEmpty) {
            effectiveRegion = sm.currentStaffDetails!.staffRegionId;
          }
        } catch (_) {}
      }
    }
    return Consumer<DbProviderForStoreOperator>(
        builder: (context1, value1, child) {
          int totalDamage = value1.totalFilledDamaged.toInt();
          int totalBottles = value1.fiveGallonData['filled']! +
              value1.fiveGallonData['empty']!;
          return  value1.isDashLoading?
          Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale:5,)):Scaffold(
            backgroundColor: whiteF4F4,
            body: RefreshIndicator(
              onRefresh: () async {
                await value1.fetchDashboardData();
                await value1.fetchCurrentStockStatus();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child:
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Consumer2<DbProviderForStoreOperator,SalesManagerMainProvider>(
                                  builder: (context,value,salesManagerProvider,child) {
                                    return InkWell(
                                      onTap: () async{
                                    callNext(RouteStatsTablePage(regionId: effectiveRegion,), context);
                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/lodedIcon.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                    value.totalLoaded.toInt().toString(),
                                                    style: GoogleFonts.inter(
                                                      color: blue3F9D,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Total Load",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 10,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: Consumer2<DbProviderForStoreOperator,SalesManagerHomeScreenProvider>(
                                  builder: (context32,salesManagerPro,smPro,child) {
                                    return InkWell(
                                      onTap: () {
                                        callNext(RouteStatsTablePage(regionId: effectiveRegion,), context);
                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 13),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/unlodedTotal.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(salesManagerPro.totalUnloaded.toInt().toString(),
                                                    style: GoogleFonts.inter(
                                                      color: blue3F9D,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Total Returned",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 9,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: Consumer2<DbProviderForStoreOperator,SalesManagerMainProvider>(
                                  builder: (context,value,salesManagerProvider,child) {
                                    return InkWell(
                                      onTap: () async{
                                        callNext(RouteStatsTablePage(regionId: effectiveRegion,), context);
                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/damageBottle.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                    totalDamage.toString(),
                                                    style: GoogleFonts.inter(
                                                      color: blue3F9D,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Damage",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 10,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: Consumer2<DbProviderForStoreOperator,SalesManagerHomeScreenProvider>(
                                  builder: (context32,salesManagerPro,smPro,child) {
                                    return InkWell(
                                      onTap: () {
                                        callNext(RouteStatsTablePage(regionId: effectiveRegion,), context);
                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 13),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/emptyBottle.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(salesManagerPro.totalEmpty.toInt().toString(),
                                                    style: GoogleFonts.inter(
                                                      color: blue3F9D,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Empty Bottles",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 9,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: Consumer2<DbProviderForStoreOperator,SalesManagerHomeScreenProvider>(
                                  builder: (context32,salesManagerPro,smPro,child) {
                                    return InkWell(
                                      onTap: () {
                                        callNext(RouteStatsTablePage(regionId: effectiveRegion,), context);
                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 13),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/totalSales.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(salesManagerPro.totalSold.toInt().toString(),
                                                    style: GoogleFonts.inter(
                                                      color: blue3F9D,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Sales",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 9,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: Consumer2<Damagecontroller,SalesManagerHomeScreenProvider>(
                                  builder: (context32,salesManagerPro,smPro,child) {
                                    return InkWell(
                                      onTap: () async {
                                        // show loader
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (BuildContext context) {
                                            return Center(
                                              child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
                                            );
                                          },
                                        );
              
              
                                        await Future.delayed(const Duration(milliseconds: 700));
              
                                        salesManagerPro.clearFiltersRRRR();
              
                                        // close loader
                                        Navigator.pop(context);
              
                                        // navigate
                                        callNext(DamageReportStoreOperatorScreen(), context);
                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 13),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/damageBottle.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Text("Damage Report",
                                                style: GoogleFonts.inter(
                                                  color: grey5454,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 11,
                                                )),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT15,
                        Bottlestatus_Web(
                          showDamagedSection: true,
                          title: '5 Gallon Bottles - $totalBottles',
                          filledCount: value1.fiveGallonData['filled'].toString(),
                          emptyCount: value1.fiveGallonData['empty'].toString(),
                          damagedCount:totalDamage.toString(),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Container(
                          decoration: BoxDecoration(
                              ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(5),
                                child: Text_Widget(
                                  text: 'Pet Bottles',
                                  color: black1111,
                                  fontweight: FontWeight.w600,
                                  fontSize: font14,
                                ),
                              ),
                              value1.petBottlesData.isEmpty
                                  ? const Padding(
                                padding: EdgeInsets.all(10),
                                child: Text('No Pet Bottles Available'),
                              )
                                  :
                              ListView.builder(
                                itemCount: value1.petBottlesData.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  String productId = value1.petBottlesData.keys.elementAt(index);
                                  Map<String, dynamic> petBottleItem = value1.petBottlesData[productId]!;
              
                                  return _buildItemContainer(width, height, petBottleItem,);
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Container(
                          decoration: BoxDecoration(
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(5),
                                child: Text_Widget(
                                  text: 'Accessories',
                                  color: black1111,
                                  fontweight: FontWeight.w600,
                                  fontSize: font14,
                                ),
                              ),
                              value1.accessoriesData.isEmpty
                                  ? const Padding(
                                padding: EdgeInsets.all(10),
                                child: Text('No Accessories Available'),
                              )
                                  :
                              ListView.builder(
                                itemCount: value1.accessoriesData.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  String productId = value1.accessoriesData.keys.elementAt(index);
                                  Map<String, dynamic> accessoryItem = value1.accessoriesData[productId]!;
                                  return _buildItemContainer(width, height, accessoryItem,);
                                },
                              ),
              
                              Container(
                                decoration: BoxDecoration(
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: Text_Widget(
                                        text: 'Service Products',
                                        color: black1111,
                                        fontweight: FontWeight.w600,
                                        fontSize: font14,
                                      ),
                                    ),
                                    value1.serviceData.isEmpty
                                        ? const Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Text('No Service Products Available'),
                                    )
                                        :
                                    ListView.builder(
                                      itemCount: value1.serviceData.length,
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemBuilder: (BuildContext context, int index) {
                                        String productId = value1.serviceData.keys.elementAt(index);
                                        Map<String, dynamic> petBottleItem = value1.serviceData[productId]!;
              
                                        return _buildItemContainer(width, height, petBottleItem,);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 15,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                   ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: Text_Widget(
                                        text: 'Others',
                                        color: black1111,
                                        fontweight: FontWeight.w600,
                                        fontSize: font14,
                                      ),
                                    ),
                                    value1.othersData.isEmpty
                                        ? const Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Text('No others Available'),
                                    )
                                        :
                                    ListView.builder(
                                      itemCount: value1.othersData.length,
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemBuilder: (BuildContext context, int index) {
                                        String productId = value1.othersData.keys.elementAt(index);
                                        Map<String, dynamic> petBottleItem = value1.othersData[productId]!;
              
                                        return _buildItemContainer(width, height, petBottleItem,);
                                      },
                                    ),
                                  ],
                                ),
                              ),
              
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        });
  }

  Widget _buildTableRow(String label, String value, bool isLast) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: isLast ? BorderSide.none :  BorderSide(
            color: Color(0xF5F5F5).withOpacity(1),
            width: 2,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          Container(
            width: 1,
            height: 40,
            color: Color(0xF5F5F5).withOpacity(1),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class dashBoardScreenManager extends StatefulWidget {
  final String regionId;
  const dashBoardScreenManager({
    super.key,
    required this.regionId
  });

  @override
  State<dashBoardScreenManager> createState() => _dashBoardScreenManagerState();
}

class _dashBoardScreenManagerState extends State<dashBoardScreenManager> {
  String _getEffectiveRegionId(BuildContext context) {
    if (widget.regionId.isNotEmpty) {
      return widget.regionId;
    }
    try {
      final storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
      if (storeManagerProvider.currentStaffDetails?.staffRegionId != null &&
          storeManagerProvider.currentStaffDetails!.staffRegionId.isNotEmpty) {
        return storeManagerProvider.currentStaffDetails!.staffRegionId;
      }
    } catch (_) {}
    return '';
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      String effectiveRegion = _getEffectiveRegionId(context);
      if (effectiveRegion.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        effectiveRegion = prefs.getString('staffRegionId') ??
            prefs.getString('operatorRegionId') ??
            '';
      }
      if (effectiveRegion.isNotEmpty && mounted) {
        final dbProvider =
            Provider.of<DbProviderForStoreOperator>(context, listen: false);
        dbProvider.fetchDashboardDataStoreManager(effectiveRegion);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final effectiveRegion = _getEffectiveRegionId(context);
    return Scaffold(
      backgroundColor: whiteFFFF,
      body:
      Consumer<DbProviderForStoreOperator>(
          builder: (context1, value1, child) {
            int totalDamage = value1.totalFilledDamaged.toInt() + value1.totalEmptyDamaged.toInt();
            int totalBottles = value1.fiveGallonData['filled']! +
                value1.fiveGallonData['empty']!;
            return  value1.isDashLoading?
            Center(child: CircularProgressIndicator(),):Scaffold(
              backgroundColor: whiteF4F4,
              body: RefreshIndicator(
                onRefresh: () async {
                  String targetRegion = effectiveRegion;
                  if (targetRegion.isEmpty) {
                    final prefs = await SharedPreferences.getInstance();
                    targetRegion = prefs.getString('staffRegionId') ??
                        prefs.getString('operatorRegionId') ??
                        '';
                  }
                  if (targetRegion.isNotEmpty) {
                    await value1.fetchDashboardDataStoreManager(targetRegion);
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child:
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Consumer2<DbProviderForStoreOperator,SalesManagerMainProvider>(
                                  builder: (context,value,salesManagerProvider,child) {
                                    return InkWell(
                                      onTap: () async{

                                    callNext(RouteStatsTablePageManager(regionId: effectiveRegion,), context);

                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/lodedIcon.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                    value.totalLoaded.toInt().toString(),
                                                    style: GoogleFonts.inter(
                                                      color: blue3F9D,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Total Load",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 10,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: Consumer2<DbProviderForStoreOperator,SalesManagerHomeScreenProvider>(
                                  builder: (context32,salesManagerPro,smPro,child) {
                                    return InkWell(
                                      onTap: () {
                                        callNext(RouteStatsTablePageManager(regionId: effectiveRegion,), context);
                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 13),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/unlodedTotal.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(salesManagerPro.totalUnloaded.toInt().toString(),
                                                    style: GoogleFonts.inter(
                                                      color: blue3F9D,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Total Returned",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 9,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: Consumer2<DbProviderForStoreOperator,SalesManagerMainProvider>(
                                  builder: (context,value,salesManagerProvider,child) {
                                    return InkWell(
                                      onTap: () async{
                                        callNext(RouteStatsTablePage(regionId: effectiveRegion,), context);
                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/damageBottle.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                    totalDamage.toString(),
                                                    style: GoogleFonts.inter(
                                                      color: blue3F9D,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Damage",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 10,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),
                            sizedBoxWT15,
                            Expanded(
                              child: Consumer2<DbProviderForStoreOperator,SalesManagerHomeScreenProvider>(
                                  builder: (context32,salesManagerPro,smPro,child) {
                                    return InkWell(
                                      onTap: () {
                                        callNext(RouteStatsTablePage(regionId: effectiveRegion,), context);
                                      },
                                      child: Container(
                                        width: width / 2.25,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 13),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/emptyBottle.png",
                                              scale: 3.6,
                                            ),
                                            const SizedBox(
                                              width: 7,
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(salesManagerPro.totalEmpty.toInt().toString(),
                                                    style: GoogleFonts.inter(
                                                      color: blue3F9D,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16,
                                                    )),
                                                Text("Empty Bottles",
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 9,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                            ),

                          ],
                        ),
                        sizedBoxHT10,
                        Consumer2<DbProviderForStoreOperator,SalesManagerHomeScreenProvider>(
                            builder: (context32,salesManagerPro,smPro,child) {
                              return InkWell(
                                onTap: () {
                                  callNext(RouteStatsTablePageManager(regionId: effectiveRegion,), context);
                                },
                                child: Container(
                                  width: width / 2.25,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 13),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/totalSales.png",
                                        scale: 3.6,
                                      ),
                                      const SizedBox(
                                        width: 7,
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(salesManagerPro.totalSold.toInt().toString(),
                                              style: GoogleFonts.inter(
                                                color: blue3F9D,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                              )),
                                          Text("Sales",
                                              style: GoogleFonts.inter(
                                                color: grey5454,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 9,
                                              )),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
    );
  }

  Widget _buildTableRow(String label, String value, bool isLast) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: isLast ? BorderSide.none :  BorderSide(
            color: Color(0xF5F5F5).withOpacity(1),
            width: 2,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          Container(
            width: 1,
            height: 40,
            color: Color(0xF5F5F5).withOpacity(1),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class Bottlestatus_Web extends StatelessWidget {
  final String title;
  final String filledCount;
  final String emptyCount;
  final String damagedCount;
  final bool? showDamagedSection;
  const Bottlestatus_Web(
      {super.key,
        required this.title,
        required this.filledCount,
        required this.emptyCount,
        required this.damagedCount,
        this.showDamagedSection});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, ),
      //margin: const EdgeInsets.symmetric(horizontal: 16,),
      decoration: BoxDecoration(
          color: blue4E9E,
          borderRadius: BorderRadius.circular(17),
          image: const DecorationImage(
            image: AssetImage('assets/bottleStatusBG_Img.png'),
            fit: BoxFit.cover,
          )),
      child: Column(
        children: [
          Text_Widget(
            text: title,
            color: whiteFFFF,
            fontSize: 13,
            fontweight: wt600,
          ),
          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  Image(image: AssetImage('assets/bottleFilled_Img.png',),width: 50,height:70,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: filledCount,
                        fontSize:12,
                        fontweight: wt600,
                        color: whiteFFFF,
                      ),
                      Text_Widget(
                        text: 'Filled',
                        fontSize:12,
                        color: whiteFFFF,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                child: Row(
                  children: [
                     Image(
                        image: AssetImage('assets/bottleEmpty_Img.png'),width: 50,height:60,),
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: emptyCount,
                            fontSize: 12,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: 'Empty',
                            fontSize:12,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              showDamagedSection == true
                  ? SizedBox(
                child: Row(
                  children: [
                    const Image(
                        image: AssetImage(
                            'assets/bottleDamage_Img.png'),width: 50,height:60,),
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: damagedCount,
                            fontSize: 12,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: 'Damaged',
                            fontSize:12,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
                  : SizedBox()
            ],
          )
        ],
      ),
    );
  }
}

Widget _buildItemContainer(double width, double height, Map<String, dynamic> item) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    margin: const EdgeInsets.symmetric(vertical: 5),
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      color: whiteFFFF,
    ),
    child: Row(
      children: [
        Container(
          height: height / 19,
          width: 50,
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                color: grey0D0D,
                blurRadius: 1,
                spreadRadius: 1,
              ),
            ],
            color: whiteFFFF,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              item['imageUrl'],
              // fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.broken_image,
                color: Colors.grey,
                size: 2,
              ),
            ),
          ),
        ),
        Expanded(
          child: Text_Widget(
            text: item['productName'],
            fontSize: font13,
          ),
        ),
        const SizedBox(width: 8),
        Text_Widget(
          text: item['quantity'].toString(),
          fontSize: font16,
          fontweight: wt600,
        ),
      ],
    ),
  );
}
