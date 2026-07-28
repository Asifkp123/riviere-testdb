import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ClosingCompleted.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Widgets/dailyClosingTable.dart';
import '../../../Store Operator/Widgets/dailyFinalClosingScreen.dart';
import '../../../Store Operator/modals/class.dart';
import '../../../Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../../../Store Operator/views/routeHomeScreen/Widget/LoadedAndUnLoadedList_Approved.dart';
import '../../Controllers/store_manager_web_controller.dart';

class DailyClosingPageStoreManagerWeb extends StatelessWidget {
  final bool executive;
  String? regionId;
  String? routeID;
  String? executiveName;
  String? routenumber;
  String? executiveId;
   DailyClosingPageStoreManagerWeb({super.key,this.executive = false,required this.regionId,required
   this.routeID,required this.executiveName,required this.routenumber,this.executiveId});

  @override
  Widget build(BuildContext context) {
    final storeProvider = Provider.of<StoreManagerWebProvider>(context);
    print("Executive closed for name: $executiveName");
    print("Executive closed for ID: $executiveId");
    print("Executive closed route ID: $routeID");
    final List<String> gallonBottleImg = [
      'assets/bottleFilled_Img.png',
      'assets/bottleEmpty_Img.png'
    ];
    final List<String> petBottleImg = [
      "assets/petBottles/220ml.png",
      "assets/petBottles/b330ml.png",
      "assets/petBottles/b500ml.png",
      'assets/petBottles/petBottle.png'
    ];

    final selectedRoute = storeProvider.selectedRoutee;
    final transferType = selectedRoute?.transferType?.toUpperCase() ?? '';
    final transferStatus = selectedRoute?.dailyClosingStatus ?? "";
    // print("=== DEBUG INFO ===");
    // print("Executive mode: $executive");
    // print("Route Number: $routenumber");
    // print("Executive Name: $executiveName");
    // print("Transfer Status: $transferStatus");
    // print("Transfer Type: $transferType");
    // print("Selected Route Status: ${selectedRoute?.dailyClosingStatus}");
    // print("==================");
    bool isLoaded = false;
    bool isUnloaded = false;
    bool isBoth = false;

    if (transferType == 'LOADED') {
      isLoaded = true;
    } else if (transferType == 'UNLOADED') {
      isUnloaded = true;
    } else if (transferType == 'BOTH' || (transferType != 'LOADED' && transferType != 'UNLOADED' && selectedRoute != null)) {
      isBoth = true;
    }


    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    final value = Provider.of<StoreManagerWebProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    color: whiteFFFF, border: Border.all(color: greyEBEB)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        provider.backToPreviusDailyClosing();
                      },
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Color(
                                    0x14000000), // Equivalent to #00000014 (8% opacity)
                                offset: Offset(0, 0), // No offset
                                blurRadius: 16, // Blur radius
                                spreadRadius: 0, // Spread radius
                              ),
                            ],
                            border: Border.all(color: greyEBEB)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.chevron_left,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: width / 50,
                    ),
                    Text_Widget(
                      text: "Daily Final Closing",
                      fontSize: 18,
                      fontweight: FontWeight.w500,
                      color: black1111,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              executive
                  ? BottleTrackerTableExecutive()
                  : BottleTrackerTable(),

            ],
          ),
        ),
      ),

        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 23),
          child:
          Consumer<DbProviderForStoreOperator>(
            builder: (context3,opera,child) {
              return PrimaryButton_Widget(
                  text: "Approve",
                  onPressed: () => showDialog(
                    context: context,
                    builder: (context) =>
                        AlertBox_ProcessCompletedForStoreOperator(
                          onCancel: () {
                            provider.backToPreviusDailyClosing();
                          },
                          onConfirm: () async {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (BuildContext context) {
                                return WillPopScope(
                                  onWillPop: () async => false,
                                  child: AlertDialog(
                                    content: Row(
                                      children: [
                                        CircularProgressIndicator(),
                                        SizedBox(width: 20),
                                        Text("Processing..."),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                            print("clicked.......");
                            if (executive == true) {
                              if (executiveId != null) {
                                value.statusSetting(from: "closing",executiveId: executiveId);
                                await storeProvider.closedStockTranferExecutive(executiveId!);
                                await storeProvider.dailyClosingExecutive(executiveId: executiveId!);
                                print("Executive closed for ID: $executiveId");
                              } else {
                                print("Error: Executive data is null");
                              }
                            } else {
                              if (routenumber != null) {
                                value.statusSetting(from: "closing",routeId: routeID);
                                await storeProvider.closedStockTranferRoute(routenumber!);
                                await storeProvider.dailyClosingRoute(routeNumber: routenumber!);
                                print("Route closed for number: $routenumber");
                              } else {
                                print("Error: Route number is null, skipping route closing");
                              }
                            }
                            await storeProvider.fetchDailyClosingCounts(regionId: regionId??'');
                            Navigator.pop(context);

                            provider.selectedIndex == 0
                                ? {
                              Navigator.pop(context),
                              provider.backToPreviusDailyClosing(),
                              provider.backToTransferStatusScreenForRoute(),
                              provider.backToPreviousrouteBottleStoreWebScreen(),
                              provider.backToPreviousScreen(),
                            }
                                : {
                              Navigator.pop(context),
                              provider.backToPreviusDailyClosing(),
                              provider.backToTransferStatusScreen(),
                              provider.backToPreviousScreen(),
                            };
                          },
                        ),
                  ));

            }
          )
        )
    );
  }
}

class AlertBox_ProcessCompletedForStoreOperator extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  AlertBox_ProcessCompletedForStoreOperator({
    super.key,
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text_Widget(
                  text: 'Closing Completed',
                  fontSize: font16,
                  fontweight: wt500,
                ),
                Text_Widget(
                  text:
                  'Daily Closing Process completed. Confirm to update in records.',
                  fontSize: font12,
                  fontweight: wt400,
                ),
              ],
            ),
          ),
          sizedBoxHT25,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: () {
                  onCancel();
                  Navigator.pop(context);
                },
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: greyF4F4,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Cancel",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              InkWell(
                onTap: onConfirm,
                child: Container(
                  height: height / 23,
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: blue3F9D,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Confirm",
                      fontSize: font14,
                      fontweight: wt600,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard(
      {super.key,
        required this.productName,
        required this.productImage,
        required this.loadedCount,
        required this.unloadedCount});
  final String productName;
  final String productImage;
  final int loadedCount;
  final int unloadedCount;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      //margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
      width: width / 1.1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          Flexible(
            flex: 5,
            child: Row(
              children: [
                Container(
                    height: height / 19,
                    width: 50,
                    margin: const EdgeInsets.only(
                        right: 10),
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(10),
                      boxShadow: const [
                        BoxShadow(
                          color: grey0D0D,
                          blurRadius: 1,
                          spreadRadius: 1,
                        ),
                      ],
                      color: whiteFFFF,
                    ),
                    child: Image.asset(
                      productImage,
                      fit: BoxFit.contain,
                    )),
                Text_Widget(
                  text: productName,
                  fontSize: font14,
                ),
              ],
            ),
          ),
          //const Spacer(),
          Flexible(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        CupertinoIcons.arrow_up_circle_fill,
                        size: 24,
                        color: greenA140,
                      ),
                      Text_Widget(
                        text: loadedCount.toString(),
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
                sizedBoxWT5,
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        CupertinoIcons.arrow_down_circle_fill,
                        size: 24,
                        color: grey5D5D,
                      ),
                      Text_Widget(
                        text: unloadedCount.toString(),
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BottleTrackerTableStoreManagerExe extends StatelessWidget {
  const BottleTrackerTableStoreManagerExe({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dbprovider = Provider.of<DashboardScreenProviderForStoreManager>(context, listen: false);
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          // 5 Gallon Bottle Header
          Container(
            width: double.infinity,
            color: const Color(0xFF0099CC),
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: const Text(
              '5 Gallon Bottle',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16.0,
              ),
              textAlign: TextAlign.center,
            ),
          ),


          _buildDataRow('Total Loaded',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalLoadedCount.toString()),

          _buildDataRow('Total Sales',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalSalesCount.toString()),

          _buildDataRow('Damaged',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.damagedCount.toString()),

          _buildDataRow('Customer Damage',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.customerDamage.toString()),

          _buildDataRow('Balance',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.balance.toString()),


          _buildDataRow('Short',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.shortageCount.toString()),

          _buildDataRow('Add',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.excessCount.toString()),

          _buildDataRow('Empty',
              dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalEmptybottleCount.toString()),



          // Accessory Header
          Container(
            color: const Color(0xFF0099CC),
            child: Row(
              children: const [
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                    child: Text(
                      'Accessories',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                    child: Text(
                      'Issued',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                    child: Text(
                      'Return',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: dbprovider.dailyProductSummaryList.map((item) {
              return _buildAccessoryRow(
                item.name,
                item.loaded.toString(),
                item.unloaded.toString(),
              );
            }).toList(),
          )
        ],
      ),
    );
  }

  // Helper method for bottle data rows
  Widget _buildDataRow(String label, String value) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          Container(
            width: 1.0,
            height: 40.0,
            color: Colors.grey.shade300,
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method for accessory rows
  Widget _buildAccessoryRow(String accessory, String issued, String returned) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Text(
                accessory,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          Container(
            width: 1.0,
            height: 40.0,
            color: Colors.grey.shade300,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                issued,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          Container(
            width: 1.0,
            height: 40.0,
            color: Colors.grey.shade300,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                returned,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}







class BottleTrackerTable extends StatelessWidget {
  const BottleTrackerTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dbprovider =
    Provider.of<DashboardScreenProviderForStoreManager>(context, listen: false);
    bool hasLoadData = _hasLoadData(dbprovider);
    bool hasUnloadData = _hasUnloadData(dbprovider);

    return Column(
      children: [
        Container(
            child: Card(
              color: whiteF7F7,
              elevation: 0,
              child: Column(children: [
                /// Load Section
                if (hasLoadData) ...[
                  _buildLoadSection(dbprovider),
                  sizedBoxHT15,
                ],

                /// Unload Section
                if (hasUnloadData) _buildUnloadSection(dbprovider),

                if (!hasLoadData && !hasUnloadData)
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'No transfer data available',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                sizedBoxHT15,

                /// sale............
                Card(
                  elevation: 2,
                  margin: EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    children: [
                      // Header
                      Container(
                        child: Column(
                          children: [
                            Container(
                              height: 50,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Product',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Quantity header
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Facility',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ), // Quantity header
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Sale',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ), // Quantity header
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Price',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Data rows
                            dbprovider.salesDataList.isEmpty
                                ? Container(
                              height: 60,
                              child: Center(
                                child: Text(
                                  'No sales data available',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 14.0,
                                  ),
                                ),
                              ),
                            )
                                : Column(
                              children: List.generate(
                                dbprovider.salesDataList.length,
                                    (index) {
                                  final salesItem = dbprovider.salesDataList[index];
                                  return Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        left: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        right: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        // Product name
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                            decoration: BoxDecoration(
                                              border: Border(
                                                right: BorderSide(
                                                  color: Colors.grey.shade300,
                                                  width: 1.0,
                                                ),
                                              ),
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                salesItem['productName'] ?? '',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),

                                        Expanded(
                                          flex: 1,
                                          child: Center(
                                            child: Text(
                                              salesItem['facilityQuantity'].toString(),
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w900,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),Expanded(
                                          flex: 1,
                                          child: Center(
                                            child: Text(
                                              salesItem['normalQuantity'].toString(),
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w900,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ), Expanded(
                                          flex: 1,
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                  (salesItem['totalAmount'] ?? 0.0).toStringAsFixed(2),

                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w900,
                                                    color: Colors.black
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                ),

                /// 5 gallon ..........
                sizedBoxHT15,
                Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        color: const Color(0xFF0099CC),
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: const Text(
                          '5 Gallon Bottle',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      // _buildDataRow('Total Loaded',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalLoadedCount.toString()),
                      //
                      // _buildDataRow('Total Sales',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalSalesCount.toString()),
                      //
                      // _buildDataRow('Balance',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.balance.toString()),
                      _buildDataRow(
                          'New Customer',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newCustomerCount.toString()),
                      _buildDataRow(
                          'New PetBottle Customer',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newPetBottleCustomerCount.toString()),
                      _buildDataRow(
                          'New Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newAgreementCount.toString()),
                      _buildDataRow(
                          'Deposit Bottles',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.depositBottlesCount.toString()),

                      _buildDataRow(
                          'Extra Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.extraAgreementCount.toString()),

                      _buildDataRow(
                          'Return Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.returnAgreementCount.toString()),

                      _buildDataRow(
                          'Cancel Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.cancelAgreementCount.toString()),

                      _buildDataRow(
                          'Loss Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.lostAgreementCount.toString()),

                      _buildDataRow(
                          'Deposit Return',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.totalDepositCount.toString()),
                      _buildDataRow(
                          'Canceled Foc Bottles',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.cancelFocBottle.toString()),
                      _buildDataRow(
                          'Short',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.shortageCount.toString()),

                      _buildDataRow(
                          'Additional',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.excessCount.toString()),

                      _buildDataRow(
                          'Damaged',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.damagedCount.toString()),

                      _buildDataRow('Customer Damage',
                          dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.customerDamage.toString()),
                      //

                      // _buildDataRow('Empty',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalEmptybottleCount.toString()),
                    ],
                  ),
                )
              ]
              ),
            )
        )
      ],
    );
  }

  Widget _buildLoadSection(DashboardScreenProviderForStoreManager dbprovider) {
    List<int> visibleProductIndices = _getVisibleLoadProductIndices(dbprovider);
    int visibleProductCount = visibleProductIndices.length;

    double headerHeight = 50;
    double rowHeight = 40;
    double totalHeight = headerHeight + (visibleProductCount * rowHeight);

    return Container(
      height: totalHeight,
      child: Column(
        children: [
          // Header Row
          Container(
            height: headerHeight,
            child: Row(
              children: [
                // Fixed "Load" header
                Container(
                  width: 150,
                  color: const Color(0xFF0099CC),
                  child: const Center(
                    child: Text(
                      'Load',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                ),
                // Scrollable headers
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    key: const Key(
                        'load_header_scroll'),
                    child: Row(
                      children: [
                        // Dynamic headers
                        ...List.generate(
                          dbprovider.loadedTransfers.length > 0
                              ? dbprovider.loadedTransfers.length
                              : 1,
                              (index) => Container(
                            width: 80,
                            color: const Color(0xFF0099CC),
                            child: Center(
                              child: Text(
                                _getDynamicHeader(
                                    index, dbprovider.loadedTransfers),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Fixed Total header
                        Container(
                          width: 80,
                          color: const Color(0xFF0099CC),
                          child: const Center(
                            child: Text(
                              'Total',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Row(
              children: [
                // Fixed product names column
                Container(
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: visibleProductIndices.map((index) {
                      return Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                  color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _getLoadProductName(index, dbprovider),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                // Scrollable data columns
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    key: const Key(
                        'load_content_scroll'),
                    child: Row(
                      children: [
                        // Data columns
                        ...List.generate(
                          dbprovider.loadedTransfers.length > 0
                              ? dbprovider.loadedTransfers.length
                              : 1,
                              (columnIndex) => Container(
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children:
                              visibleProductIndices.map((productIndex) {
                                return Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300,
                                            width: 1.0),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _getLoadColumnValue(productIndex,
                                            columnIndex, dbprovider)
                                            .toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        // Fixed Total column
                        Container(
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: visibleProductIndices.map((index) {
                              return Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade300,
                                          width: 1.0),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _getLoadTotalValue(index, dbprovider)
                                          .toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xff2C3F9D),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnloadSection(DashboardScreenProviderForStoreManager dbprovider) {
    List<int> visibleProductIndices =
    _getVisibleUnloadProductIndices(dbprovider);
    int visibleProductCount = visibleProductIndices.length;

    double headerHeight = 50;
    double rowHeight = 40;
    double totalHeight = headerHeight + (visibleProductCount * rowHeight);

    return Container(
      height: totalHeight,
      child: Column(
        children: [
          // Header Row
          Container(
            height: headerHeight,
            child: Row(
              children: [
                // Fixed "Unload" header
                Container(
                  width: 150,
                  color: const Color(0xFF0099CC),
                  child: const Center(
                    child: Text(
                      'Unload',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                ),
                // Scrollable headers
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    key: const Key(
                        'unload_header_scroll'),
                    child: Row(
                      children: [
                        // Dynamic headers
                        ...List.generate(
                          dbprovider.unloadedTransfers.length > 0
                              ? dbprovider.unloadedTransfers.length
                              : 1,
                              (index) => Container(
                            width: 80,
                            color: const Color(0xFF0099CC),
                            child: Center(
                              child: Text(
                                _getDynamicHeaderForUnload(
                                    index, dbprovider.unloadedTransfers),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Fixed Total header
                        Container(
                          width: 80,
                          color: const Color(0xFF0099CC),
                          child: const Center(
                            child: Text(
                              'Total',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Row(
              children: [
                // Fixed product names column
                Container(
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: visibleProductIndices.map((index) {
                      return Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                  color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _getUnloadProductName(index, dbprovider),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                // Scrollable data columns
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    key: const Key(
                        'unload_content_scroll'),
                    child: Row(
                      children: [
                        // Data columns
                        ...List.generate(
                          dbprovider.unloadedTransfers.length > 0
                              ? dbprovider.unloadedTransfers.length
                              : 1,
                              (columnIndex) => Container(
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children:
                              visibleProductIndices.map((productIndex) {
                                return Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300,
                                            width: 1.0),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _getUnloadColumnValue(productIndex,
                                            columnIndex, dbprovider)
                                            .toString(),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        // Fixed Total column
                        Container(
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: visibleProductIndices.map((index) {
                              return Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade300,
                                          width: 1.0),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _getUnloadTotalValue(index, dbprovider)
                                          .toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xff2C3F9D),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  bool _hasLoadData(DashboardScreenProviderForStoreManager dbprovider) {
    return dbprovider.loadedTransfers.isNotEmpty &&
        _getVisibleLoadProductIndices(dbprovider).isNotEmpty;
  }


  bool _hasUnloadData(DashboardScreenProviderForStoreManager dbprovider) {
    return dbprovider.unloadedTransfers.isNotEmpty &&
        _getVisibleUnloadProductIndices(dbprovider).isNotEmpty;
  }

  List<int> _getVisibleLoadProductIndices(
      DashboardScreenProviderForStoreManager dbprovider) {
    List<int> visibleIndices = [];
    int totalProductCount = _getLoadProductCount(dbprovider);

    for (int i = 0; i < totalProductCount; i++) {
      int totalValue = _getLoadTotalValue(i, dbprovider);
      if (totalValue > 0) {
        visibleIndices.add(i);
      }
    }

    return visibleIndices;
  }

  List<int> _getVisibleUnloadProductIndices(
      DashboardScreenProviderForStoreManager dbprovider) {
    List<int> visibleIndices = [];
    int totalProductCount = _getUnloadProductCount(dbprovider);

    for (int i = 0; i < totalProductCount; i++) {
      int totalValue = _getUnloadTotalValue(i, dbprovider);
      if (totalValue > 0) {
        visibleIndices.add(i);
      }
    }

    return visibleIndices;
  }


  int _getLoadProductCount(DashboardScreenProviderForStoreManager dbprovider) {
    return 2 +
        dbprovider.dailyProductSummaryList
            .length;
  }

  String _getLoadProductName(int index, DashboardScreenProviderForStoreManager dbprovider) {
    if (index == 0) {
      return "Filled Five Gallon Bottle";
    } else if (index == 1) {
      return "Empty Five Gallon Bottle";
    } else {
      int productIndex = index - 2;
      if (productIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[productIndex].name;
      }
    }
    return "";
  }

  int _getUnloadProductCount(DashboardScreenProviderForStoreManager dbprovider) {
    return 2 +
        dbprovider.dailyProductSummaryList
            .length;
  }


  String _getUnloadProductName(
      int index, DashboardScreenProviderForStoreManager dbprovider) {
    if (index == 0) {
      return "Filled Five Gallon Bottle";
    } else if (index == 1) {
      return "Empty Five Gallon Bottle";
    } else {
      int productIndex = index - 2;
      if (productIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[productIndex].name;
      }
    }
    return "";
  }

  String _getDynamicHeader(
      int index,
      List<StockTransferClassForReport> transfers,
      ) {
    final transfer = transfers[index];
    final adminType = transfer.addedByType?.toUpperCase() ?? '';

    // If Driver / Sales Executive → Show Route + Name
    if (adminType == "DRIVER") {
      final route = transfer.routeNumber ?? '';
      return route.replaceAll('[', '').replaceAll(']', '');
    }else if(adminType == 'SALES EXECUTIVE'){
      final route = transfer.addedByName ?? '';
      return "$route";
    }

    // Otherwise → calculate only store position
    int storePosition = 0;

    for (int i = 0; i <= index; i++) {
      final type = transfers[i].addedByType?.toUpperCase() ?? '';

      if (type != "DRIVER" && type != 'SALES EXECUTIVE') {
        storePosition++;
      }
    }

    return _getColumnHeader(storePosition);
  }
  String _getDynamicHeaderForUnload(
      int index,
      List<StockTransferClassForReport> transfers,
      ) {
    final transfer = transfers[index];
    final adminType = transfer.addedByType?.toUpperCase() ?? '';
    print(adminType);
    print("adminType");
    // If Driver / Sales Executive → Show Route + Name
    if (adminType == "DRIVER") {
      final route =  transfer.transferTo=="Route"?(transfer.transferToRouteNumber ??''):transfer.approvedByName ?? '';
      return route.replaceAll('[', '').replaceAll(']', '');
    }else if(adminType == "SALES EXECUTIVE"){
      final route = transfer.transferTo=="Route"?(transfer.transferToRouteNumber ??''):transfer.executiveName;
      return "$route";
    }

    // Otherwise → calculate only store position
    int storePosition = 0;

    for (int i = 0; i <= index; i++) {
      final type = transfers[i].addedByType?.toUpperCase() ?? '';
      print(type);
      print("type");
      if ( type != "SALES EXECUTIVE"&&type != "DRIVER") {
        storePosition++;
      }
    }

    return _getColumnHeader(storePosition);
  }
  String _getColumnHeader(int columnIndex) {
    switch (columnIndex) {
      case 1:
        return "1st";
      case 2:
        return "2nd";
      case 3:
        return "3rd";
      default:
        return "${columnIndex}th";
    }
  }


  int _getLoadColumnValue(int productIndex, int columnIndex,
      DashboardScreenProviderForStoreManager dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getLoadedProductCount(
          "Filled Five Gallon Bottle", columnIndex);
    } else if (productIndex == 1) {
      return dbprovider.getLoadedProductCount(
          "Empty Five Gallon Bottle", columnIndex);
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        String productName = dbprovider.dailyProductSummaryList[listIndex].name;
        return dbprovider.getLoadedProductCount(productName, columnIndex);
      }
    }
    return 0;
  }

  int _getLoadTotalValue(
      int productIndex, DashboardScreenProviderForStoreManager dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getTotalProductCount(
          "Filled Five Gallon Bottle", "LOADED");
    } else if (productIndex == 1) {
      return dbprovider.getTotalProductCount(
          "Empty Five Gallon Bottle", "LOADED");
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[listIndex].loaded;
      }
    }
    return 0;
  }

  int _getUnloadColumnValue(int productIndex, int columnIndex,
      DashboardScreenProviderForStoreManager dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getUnloadedProductCount(
          "Filled Five Gallon Bottle", columnIndex);
    } else if (productIndex == 1) {
      return dbprovider.getUnloadedProductCount(
          "Empty Five Gallon Bottle", columnIndex);
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        String productName = dbprovider.dailyProductSummaryList[listIndex].name;
        return dbprovider.getUnloadedProductCount(productName, columnIndex);
      }
    }
    return 0;
  }

  int _getUnloadTotalValue(
      int productIndex, DashboardScreenProviderForStoreManager dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getTotalProductCount(
          "Filled Five Gallon Bottle", "UNLOADED");
    } else if (productIndex == 1) {
      return dbprovider.getTotalProductCount(
          "Empty Five Gallon Bottle", "UNLOADED");
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[listIndex].unloaded;
      }
    }
    return 0;
  }
}

Widget _buildDataRow(String label, String value) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border(
        bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
      ),
    ),
    child: Row(
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding:
            const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        Container(
          width: 1.0,
          height: 40.0,
          color: Colors.grey.shade300,
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding:
            const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}




class BottleTrackerTableExecutive extends StatefulWidget {
  const BottleTrackerTableExecutive({Key? key}) : super(key: key);

  @override
  _BottleTrackerTableExecutiveState createState() => _BottleTrackerTableExecutiveState();
}

class _BottleTrackerTableExecutiveState extends State<BottleTrackerTableExecutive> {
  late ScrollController _loadHeaderScrollController;
  late ScrollController _loadContentScrollController;

  late ScrollController _unloadHeaderScrollController;
  late ScrollController _unloadContentScrollController;

  bool _isScrolling = false;

  @override
  void initState() {
    super.initState();

    // Initialize Load scroll controllers
    _loadHeaderScrollController = ScrollController();
    _loadContentScrollController = ScrollController();

    // Initialize Unload scroll controllers
    _unloadHeaderScrollController = ScrollController();
    _unloadContentScrollController = ScrollController();

    // Sync Load header and content scrolling
    _loadHeaderScrollController.addListener(() {
      if (!_isScrolling && _loadContentScrollController.hasClients) {
        _isScrolling = true;
        _loadContentScrollController.jumpTo(_loadHeaderScrollController.offset);
        _isScrolling = false;
      }
    });

    _loadContentScrollController.addListener(() {
      if (!_isScrolling && _loadHeaderScrollController.hasClients) {
        _isScrolling = true;
        _loadHeaderScrollController.jumpTo(_loadContentScrollController.offset);
        _isScrolling = false;
      }
    });

    // Sync Unload header and content scrolling
    _unloadHeaderScrollController.addListener(() {
      if (!_isScrolling && _unloadContentScrollController.hasClients) {
        _isScrolling = true;
        _unloadContentScrollController.jumpTo(_unloadHeaderScrollController.offset);
        _isScrolling = false;
      }
    });

    _unloadContentScrollController.addListener(() {
      if (!_isScrolling && _unloadHeaderScrollController.hasClients) {
        _isScrolling = true;
        _unloadHeaderScrollController.jumpTo(_unloadContentScrollController.offset);
        _isScrolling = false;
      }
    });
  }

  @override
  void dispose() {
    _loadHeaderScrollController.dispose();
    _loadContentScrollController.dispose();
    _unloadHeaderScrollController.dispose();
    _unloadContentScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dbprovider =
    Provider.of<DashboardScreenProviderForStoreManager>(context, listen: false);
    bool hasLoadData = _hasLoadData(dbprovider);
    bool hasUnloadData = _hasUnloadData(dbprovider);

    return Column(
      children: [
        Container(
            child: Card(
              color: whiteF7F7,
              elevation: 0,
              child: Column(children: [
                /// Load Section
                if (hasLoadData) ...[
                  _buildLoadSection(dbprovider),
                  sizedBoxHT15,
                ],

                /// Unload Section
                if (hasUnloadData) _buildUnloadSection(dbprovider),

                if (!hasLoadData && !hasUnloadData)
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'No transfer data available',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                sizedBoxHT15,

                /// sale............
                Card(
                  elevation: 2,
                  margin: EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    children: [
                      // Header
                      Container(
                        child: Column(
                          children: [
                            Container(
                              height: 50,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Product',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Quantity header
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Facility',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Sale',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ), Expanded(
                                    flex: 1,
                                    child: Container(
                                      color: const Color(0xFF0099CC),
                                      child: const Center(
                                        child: Text(
                                          'Amount',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Data rows
                            dbprovider.salesDataList.isEmpty
                                ? Container(
                              height: 60,
                              child: Center(
                                child: Text(
                                  'No sales data available',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 14.0,
                                  ),
                                ),
                              ),
                            )
                                : Column(
                              children: List.generate(
                                dbprovider.salesDataList.length,
                                    (index) {
                                  final salesItem = dbprovider.salesDataList[index];
                                  return Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        left: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        right: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        // Product name
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                            decoration: BoxDecoration(
                                              border: Border(
                                                right: BorderSide(
                                                  color: Colors.grey.shade300,
                                                  width: 1.0,
                                                ),
                                              ),
                                            ),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                salesItem['productName'] ?? '',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        // Quantity
                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                salesItem['facilityQuantity'].toString(),
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w900,
                                                    color: Colors.black
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                salesItem['normalQuantity'].toString(),
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w900,
                                                    color: Colors.black
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                salesItem['totalAmount'].toString(),
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w900,
                                                    color: Colors.black
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                ),

                /// 5 gallon ..........
                sizedBoxHT15,
                Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        color: const Color(0xFF0099CC),
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: const Text(
                          '5 Gallon Bottle',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      // _buildDataRow('Total Loaded',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalLoadedCount.toString()),
                      //
                      // _buildDataRow('Total Sales',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalSalesCount.toString()),
                      //
                      // _buildDataRow('Balance',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.balance.toString()),

                      _buildDataRow(
                          'New Customer',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newCustomerCount.toString()),
                      _buildDataRow(
                          'New PetBottle Customer',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newPetBottleCustomerCount.toString()),
                      _buildDataRow(
                          'New Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.newAgreementCount.toString()),
                      _buildDataRow(
                          'Extra Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.extraAgreementCount.toString()),

                      _buildDataRow(
                          'Return Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.returnAgreementCount.toString()),
                      _buildDataRow(
                          'Cancel Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.cancelAgreementCount.toString()),

                      _buildDataRow(
                          'Loss Agreement',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.lostAgreementCount.toString()),
                      _buildDataRow(
                          'Deposit Bottles',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.depositBottlesCount.toString()),

                      _buildDataRow(
                          'Short',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.shortageCount.toString()),

                      _buildDataRow(
                          'Additional',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.excessCount.toString()),

                      _buildDataRow(
                          'Damaged',
                          dbprovider.isLoadingDailyClosingRoute
                              ? 'Loading...'
                              : dbprovider.damagedCount.toString()),

                      _buildDataRow('Customer Damage',
                          dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.customerDamage.toString()),
                      //

                      // _buildDataRow('Empty',
                      //     dbprovider.isLoadingDailyClosingRoute ? 'Loading...' : dbprovider.totalEmptybottleCount.toString()),
                    ],
                  ),
                )
              ]
              ),
            )
        )
      ],
    );
  }

  Widget _buildLoadSection(DashboardScreenProviderForStoreManager dbprovider) {
    List<int> visibleProductIndices = _getVisibleLoadProductIndices(dbprovider);
    int visibleProductCount = visibleProductIndices.length;

    double headerHeight = 50;
    double rowHeight = 40;
    double totalHeight = headerHeight + (visibleProductCount * rowHeight);

    return Container(
      height: totalHeight,
      child: Column(
        children: [
          // Header Row
          Container(
            height: headerHeight,
            child: Row(
              children: [
                // Fixed "Load" header
                Container(
                  width: 150,
                  color: const Color(0xFF0099CC),
                  child: const Center(
                    child: Text(
                      'Load',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                ),
                // Scrollable headers
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _loadHeaderScrollController,
                    child: Row(
                      children: [
                        // Dynamic headers
                        ...List.generate(
                          dbprovider.loadedTransfers.length > 0
                              ? dbprovider.loadedTransfers.length
                              : 1,
                              (index) => Container(
                            width: 80,
                            color: const Color(0xFF0099CC),
                            child: Center(
                              child: Text(
                                _getDynamicHeader(
                                    index, dbprovider.loadedTransfers),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Fixed Total header
                        Container(
                          width: 80,
                          color: const Color(0xFF0099CC),
                          child: const Center(
                            child: Text(
                              'Total',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Row(
              children: [
                // Fixed product names column
                Container(
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: visibleProductIndices.map((index) {
                      return Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                  color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _getLoadProductName(index, dbprovider),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                // Scrollable data columns
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _loadContentScrollController,
                    child: Row(
                      children: [
                        // Data columns
                        ...List.generate(
                          dbprovider.loadedTransfers.length > 0
                              ? dbprovider.loadedTransfers.length
                              : 1,
                              (columnIndex) => Container(
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children:
                              visibleProductIndices.map((productIndex) {
                                return Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300,
                                            width: 1.0),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _getLoadColumnValue(productIndex,
                                            columnIndex, dbprovider)
                                            .toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        // Fixed Total column
                        Container(
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: visibleProductIndices.map((index) {
                              return Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade300,
                                          width: 1.0),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _getLoadTotalValue(index, dbprovider)
                                          .toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xff2C3F9D),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnloadSection(DashboardScreenProviderForStoreManager dbprovider) {
    List<int> visibleProductIndices =
    _getVisibleUnloadProductIndices(dbprovider);
    int visibleProductCount = visibleProductIndices.length;

    double headerHeight = 50;
    double rowHeight = 40;
    double totalHeight = headerHeight + (visibleProductCount * rowHeight);

    return Container(
      height: totalHeight,
      child: Column(
        children: [
          // Header Row
          Container(
            height: headerHeight,
            child: Row(
              children: [
                // Fixed "Unload" header
                Container(
                  width: 150,
                  color: const Color(0xFF0099CC),
                  child: const Center(
                    child: Text(
                      'Unload',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                ),
                // Scrollable headers
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _unloadHeaderScrollController,
                    child: Row(
                      children: [
                        // Dynamic headers
                        ...List.generate(
                          dbprovider.unloadedTransfers.length > 0
                              ? dbprovider.unloadedTransfers.length
                              : 1,
                              (index) => Container(
                            width: 80,
                            color: const Color(0xFF0099CC),
                            child: Center(
                              child: Text(
                                _getDynamicHeaderForUnload(
                                    index, dbprovider.unloadedTransfers),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Fixed Total header
                        Container(
                          width: 80,
                          color: const Color(0xFF0099CC),
                          child: const Center(
                            child: Text(
                              'Total',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    children: visibleProductIndices.map((index) {
                      return Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(
                                  color: Colors.grey.shade300, width: 1.0),
                            ),
                          ),
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _getUnloadProductName(index, dbprovider),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                // Scrollable data columns
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    controller: _unloadContentScrollController,
                    child: Row(
                      children: [
                        // Data columns
                        ...List.generate(
                          dbprovider.unloadedTransfers.length > 0
                              ? dbprovider.unloadedTransfers.length
                              : 1,
                              (columnIndex) => Container(
                            width: 80,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children:
                              visibleProductIndices.map((productIndex) {
                                return Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300,
                                            width: 1.0),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _getUnloadColumnValue(productIndex,
                                            columnIndex, dbprovider)
                                            .toString(),
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        // Fixed Total column
                        Container(
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: visibleProductIndices.map((index) {
                              return Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade300,
                                          width: 1.0),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _getUnloadTotalValue(index, dbprovider)
                                          .toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xff2C3F9D),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _hasLoadData(DashboardScreenProviderForStoreManager dbprovider) {
    return dbprovider.loadedTransfers.isNotEmpty &&
        _getVisibleLoadProductIndices(dbprovider).isNotEmpty;
  }

  bool _hasUnloadData(DashboardScreenProviderForStoreManager dbprovider) {
    return dbprovider.unloadedTransfers.isNotEmpty &&
        _getVisibleUnloadProductIndices(dbprovider).isNotEmpty;
  }

  List<int> _getVisibleLoadProductIndices(
      DashboardScreenProviderForStoreManager dbprovider) {
    List<int> visibleIndices = [];
    int totalProductCount = _getLoadProductCount(dbprovider);

    for (int i = 0; i < totalProductCount; i++) {
      int totalValue = _getLoadTotalValue(i, dbprovider);
      if (totalValue > 0) {
        visibleIndices.add(i);
      }
    }

    return visibleIndices;
  }

  List<int> _getVisibleUnloadProductIndices(
      DashboardScreenProviderForStoreManager dbprovider) {
    List<int> visibleIndices = [];
    int totalProductCount = _getUnloadProductCount(dbprovider);

    for (int i = 0; i < totalProductCount; i++) {
      int totalValue = _getUnloadTotalValue(i, dbprovider);
      if (totalValue > 0) {
        visibleIndices.add(i);
      }
    }

    return visibleIndices;
  }

  int _getLoadProductCount(DashboardScreenProviderForStoreManager dbprovider) {
    return 2 +
        dbprovider.dailyProductSummaryList
            .length;
  }


  String _getLoadProductName(int index, DashboardScreenProviderForStoreManager dbprovider) {
    if (index == 0) {
      return "Filled Five Gallon Bottle";
    } else if (index == 1) {
      return "Empty Five Gallon Bottle";
    } else {
      int productIndex = index - 2;
      if (productIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[productIndex].name;
      }
    }
    return "";
  }

  int _getUnloadProductCount(DashboardScreenProviderForStoreManager dbprovider) {
    return 2 +
        dbprovider.dailyProductSummaryList
            .length;
  }


  String _getUnloadProductName(
      int index, DashboardScreenProviderForStoreManager dbprovider) {
    if (index == 0) {
      return "Filled Five Gallon Bottle";
    } else if (index == 1) {
      return "Empty Five Gallon Bottle";
    } else {
      int productIndex = index - 2;
      if (productIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[productIndex].name;
      }
    }
    return "";
  }
  String _getDynamicHeader(
      int index,
      List<StockTransferClassForReport> transfers,
      ) {
    final transfer = transfers[index];
    final adminType = transfer.addedByType?.toUpperCase() ?? '';

    // If Driver / Sales Executive → Show Route + Name
    if (adminType == "DRIVER") {
      final route = transfer.routeNumber ?? '';
      return route.replaceAll('[', '').replaceAll(']', '');
    }else if(adminType == 'SALES EXECUTIVE'){
      final route = transfer.addedByName ?? '';
      return "$route";
    }

    // Otherwise → calculate only store position
    int storePosition = 0;

    for (int i = 0; i <= index; i++) {
      final type = transfers[i].addedByType?.toUpperCase() ?? '';

      if (type != "DRIVER" && type != 'SALES EXECUTIVE') {
        storePosition++;
      }
    }

    return _getColumnHeader(storePosition);
  }
  String _getDynamicHeaderForUnload(
      int index,
      List<StockTransferClassForReport> transfers,
      ) {
    final transfer = transfers[index];
    final adminType = transfer.addedByType?.toUpperCase() ?? '';
    print(adminType);
    print("adminType");
    // If Driver / Sales Executive → Show Route + Name
    if (adminType == "DRIVER") {
      final route =  transfer.transferTo=="Route"?(transfer.transferToRouteNumber ??''):transfer.approvedByName ?? '';
      return route.replaceAll('[', '').replaceAll(']', '');
    }else if(adminType == "SALES EXECUTIVE"){
      final route = transfer.transferTo=="Route"?(transfer.transferToRouteNumber ??''):transfer.approvedByName;
      return "$route";
    }

    // Otherwise → calculate only store position
    int storePosition = 0;

    for (int i = 0; i <= index; i++) {
      final type = transfers[i].addedByType?.toUpperCase() ?? '';
print(type);
print("type");
      if ( type != "SALES EXECUTIVE"&&type != "DRIVER") {
        storePosition++;
      }
    }

    return _getColumnHeader(storePosition);
  }
  String _getColumnHeader(int columnIndex) {
    switch (columnIndex) {
      case 1:
        return "1st";
      case 2:
        return "2nd";
      case 3:
        return "3rd";
      default:
        return "${columnIndex}th";
    }
  }

  int _getLoadColumnValue(int productIndex, int columnIndex,
      DashboardScreenProviderForStoreManager dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getLoadedProductCount(
          "Filled Five Gallon Bottle", columnIndex);
    } else if (productIndex == 1) {
      return dbprovider.getLoadedProductCount(
          "Empty Five Gallon Bottle", columnIndex);
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        String productName = dbprovider.dailyProductSummaryList[listIndex].name;
        return dbprovider.getLoadedProductCount(productName, columnIndex);
      }
    }
    return 0;
  }

  int _getLoadTotalValue(
      int productIndex, DashboardScreenProviderForStoreManager dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getTotalProductCount(
          "Filled Five Gallon Bottle", "LOADED");
    } else if (productIndex == 1) {
      return dbprovider.getTotalProductCount(
          "Empty Five Gallon Bottle", "LOADED");
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[listIndex].loaded;
      }
    }
    return 0;
  }

  int _getUnloadColumnValue(int productIndex, int columnIndex,
      DashboardScreenProviderForStoreManager dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getUnloadedProductCount(
          "Filled Five Gallon Bottle", columnIndex);
    } else if (productIndex == 1) {
      return dbprovider.getUnloadedProductCount(
          "Empty Five Gallon Bottle", columnIndex);
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        String productName = dbprovider.dailyProductSummaryList[listIndex].name;
        return dbprovider.getUnloadedProductCount(productName, columnIndex);
      }
    }
    return 0;
  }

  int _getUnloadTotalValue(
      int productIndex, DashboardScreenProviderForStoreManager dbprovider) {
    if (productIndex == 0) {
      return dbprovider.getTotalProductCount(
          "Filled Five Gallon Bottle", "UNLOADED");
    } else if (productIndex == 1) {
      return dbprovider.getTotalProductCount(
          "Empty Five Gallon Bottle", "UNLOADED");
    } else {
      int listIndex = productIndex - 2;
      if (listIndex < dbprovider.dailyProductSummaryList.length) {
        return dbprovider.dailyProductSummaryList[listIndex].unloaded;
      }
    }
    return 0;
  }

  Widget _buildDataRow(String label, String value) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Container(
            width: 1.0,
            height: 40.0,
            color: Colors.grey.shade300,
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
