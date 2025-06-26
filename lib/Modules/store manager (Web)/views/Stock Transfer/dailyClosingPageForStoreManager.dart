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
import '../../../Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../../../Store Operator/views/routeHomeScreen/Widget/LoadedAndUnLoadedList_Approved.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../homeScreen/home_screen.dart';
import 'bottleTrackerStoreManager.dart';


class DailyClosingPageStoreManagerWeb extends StatelessWidget {
  final bool executive;
  String? regionId;
  String? routeID;
  String? executiveName;
  String? routenumber;
   DailyClosingPageStoreManagerWeb({super.key,this.executive = false,required this.regionId,required
   this.routeID,required this.executiveName,required this.routenumber});

  @override
  Widget build(BuildContext context) {
    final storeProvider = Provider.of<StoreManagerWebProvider>(context);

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
    print("=== DEBUG INFO ===");
    print("Executive mode: $executive");
    print("Route Number: $routenumber");
    print("Executive Name: $executiveName");
    print("Transfer Status: $transferStatus");
    print("Transfer Type: $transferType");
    print("Selected Route Status: ${selectedRoute?.dailyClosingStatus}");
    print("==================");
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


    print("Transfer Type: $transferType");
    print("isLoaded: $isLoaded, isUnloaded: $isUnloaded, isBoth: $isBoth");



    bool isDetailsView = true; // Set this to true on your details/closing page
    bool showBothTypes = isDetailsView && storeProvider.originalLoadedData != null &&
        storeProvider.originalUnloadedData != null;



    // Create a list for 5 gallon bottles (filled and empty)
    final List<Map<String, dynamic>> fiveGallonBottles = [
      {
        'productName': 'Filled 5 Gallon Bottle',
        'quantity': selectedRoute?.fiveGallonBottle ?? 0,
        'transferType': transferType,
        'imageIndex': 0,
      },
      {
        'productName': 'Empty 5 Gallon Bottle',
        'quantity': selectedRoute?.emptyFiveGallonBottle ?? 0,
        'transferType': transferType,
        'imageIndex': 1,
      },
    ];


    List<Map<String, dynamic>> allProducts = [];
    if (selectedRoute?.otherProducts != null &&
        selectedRoute!.otherProducts!.containsKey('items') &&
        selectedRoute.otherProducts!['items'] is List) {
      allProducts = List<Map<String, dynamic>>.from(
          selectedRoute.otherProducts!['items']);
    }

    // Filter products by category
    List<Map<String, dynamic>> petBottlesList = allProducts
        .where((item) => item['productCategory'] == 'Pet Bottles')
        .toList();

    List<Map<String, dynamic>> accessoriesList = allProducts
        .where((item) => item['productCategory'] == 'Accessories')
        .toList();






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
                  ? BottleTrackerTableStoreManagerExe()
                  : BottleTrackerTableStoreManager(),

            ],
          ),
        ),
      ),

        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 23),
          child: transferStatus == "Closed"?
              SizedBox():
          Consumer<DbProviderForStoreOperator>(
            builder: (context3,opera,child) {
              return PrimaryButton_Widget(
                  text: "Approve",
                  onPressed: storeProvider.isUpdating ? null : () => showDialog(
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
                            print("cliked.......");
                            print("Debug: executive value = $executiveName");
                            print("Debug: routeNumber = $routenumber");

                            if (executiveName != null) {
                                await storeProvider.closedStockTranferExecutive(executiveName!);
                                await storeProvider.dailyClosingExecutive(executiveId:executiveName??'');
                                print("Executive closed for ID: $executiveName");
                            } else {
                              if (routenumber != null) {
                                await storeProvider.closedStockTranferRoute(routenumber!);
                                await storeProvider.dailyClosingRoute(routeId: routenumber??'');
                                print("Route closed for number: $routenumber");
                              } else {
                                print("Error: routeNumber or regionId is null, skipping route closing");
                              }
                            }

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


          _buildDataRow('Total Loaded', dbprovider.totalLoadedCount.toString()),
          _buildDataRow('Total Sales', dbprovider.totalSalesCount.toString()),
          _buildDataRow('Damaged',dbprovider.damagedCount.toString() ),
          // _buildDataRow('Balance', (dbprovider.totalLoadedCount - dbprovider.totalSalesCount).toString(),),
          // _buildDataRow('New Agreement', dbprovider.newAgreementCount.toString()),
          // _buildDataRow('Extra', dbprovider.extraAgreementCount.toString()),
          // _buildDataRow('Return', dbprovider.returnAgreementCount.toString()),
          // _buildDataRow('Cancel', dbprovider.cancelAgreementCount.toString()),
          // _buildDataRow('Loss', dbprovider.lostAgreementCount.toString()),
          // _buildDataRow('Short', dbprovider.shortageCount.toString()),
          _buildDataRow('Add',  dbprovider.excessCount.toString()),
          _buildDataRow('Empty', dbprovider.totalEmptybottleCount.toString()),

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