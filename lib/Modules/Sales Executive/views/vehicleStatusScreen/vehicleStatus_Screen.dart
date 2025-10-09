import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/shortageWidgets.dart';
import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/productionDistributionReport.dart';
import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/productionDistributionScreen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../Driver/views/homeScreen.dart/homeScreen.dart';
import '../../../SalesManager/Widgets/showBottomSheet/showBottomSheetSalesManager.dart';
import '../../../Store Operator/modals/class.dart';
import '../../controller/salesExecutiveProvider.dart';
import '../../inventoryNewReport_screen.dart';

class VehicleStatusScreen extends StatelessWidget {
  String userId,region,regionId;
  VehicleStatusScreen({super.key,required this.userId,required this.region,required this.regionId});
  // List<String> PetBottlesImages = [
  //   "assets/petBottles/petBottle.png",
  //   "assets/petBottles/petBottle.png",
  //   "assets/petBottles/petBottle.png",
  //   "assets/petBottles/petBottle.png",
  // ];
  // List<String> petbottlesName = [
  //   "220 ml x 1 Carton",
  //   "330 ml x 24 Pcs",
  //   "500 ml x 24 Pcs",
  //   "1.5 Ltr x 12 Pcs",
  // ];
  List<double> scales = [
    3,
    2.6,
    2.3,
    1,
  ];
  List<double> petbottlesScale = [3.6, 3.4, 3.2, 3];
  List<String> petbottlesImg = [
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
  ];
  List<String> accessoriesName = [
    "Hot & Cool Dispenser",
    "Bottle Rak",
    "Mini Water Dispenser",
    "Manual Pump",
    "Tissue 1*5 150 double ply",
  ];
  List<String> accessoriesImg = [
    'assets/hot&Cool Dispenser.png',
    "assets/images/bottle rak.png",
    "assets/miniwaterdispenser.png",
    "assets/manual pump.png",
    "assets/Tissue.png"
  ];
  // CustomAlertDialogNewScreen alertDialog = CustomAlertDialogNewScreen();

  @override
  Widget build(BuildContext context) {
    // alertDialog.show(
    //   context: context,
    //   message: "This section will commence only after the successful completion of all tasks and functionalities related to the Operator module, ensuring that all required processes are fully implemented and operational",
    // );
    int phoneOrderCount = 11;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveProvider>(builder: (context2, value, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        body:Consumer<SalesExecutiveProvider>(
          builder: (context2, executive, child) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(14.55),
            child: Column(
              children: [
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8)),
                  child: Column(

                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Text_Widget(
                            text: "Daily closing status : ",
                            fontSize: 14,
                            color: grey5454,
                            fontweight: FontWeight.w400,
                          ),
                          Text_Widget(
                            text: executive.dailyClosingStatus,
                            fontSize: 14,
                            color: executive.dailyClosingStatus == "Closed"?
                            Colors.green : orange9500,
                            fontweight: FontWeight.w400,
                          ),
                          sizedBoxWT8,
                        ],
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                      executive.shortageItemsForReport.isEmpty?
                      const SizedBox.shrink():
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Header Section
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.17),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Shortage",
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: executive.shortageStatus == 'APPROVED' ? Colors.green : Colors.orange,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Text(
                                      executive.shortageStatus,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Table Header
                            if (executive.shortageItemsForReport.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  border: Border(
                                    bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        "Product",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Quantity",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Amount",
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            // Data Rows
                            if (executive.shortageItemsForReport.isEmpty)
                              Container(
                                padding: const EdgeInsets.all(20),
                                child: const Text(
                                  "No shortage items",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              )
                            else
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: executive.shortageItemsForReport.length,
                                itemBuilder: (context, index) {
                                  final item = executive.shortageItemsForReport[index];
                                  final amount = (item['price'] ?? 0.0) * (item['count'] ?? 0);
                                  final isLastItem = index == executive.shortageItemsForReport.length - 1;

                                  return Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      border: !isLastItem
                                          ? Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1))
                                          : null,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            item['name'] ?? "",
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            "${item['count'] ?? 0}",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            "${amount.toString()}",
                                            textAlign: TextAlign.end,
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            if (executive.shortageRemarks.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border(
                                    top: BorderSide(color: Colors.grey[300]!, width: 1),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Reason",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...executive.shortageRemarks.map((remark) => Padding(
                                      padding: const EdgeInsets.only(bottom: 6),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "• ",
                                            style: TextStyle(
                                              color: Colors.black54,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              remark,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )).toList(),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      executive.excessItemsForReport.isEmpty?
                      SizedBox.shrink():
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Header Section
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.17),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Excess",
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Table Header
                            if (executive.excessItemsForReport.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  border: Border(
                                    bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        "Product",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Quantity",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Amount",
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            // Data Rows
                            if (executive.excessItemsForReport.isEmpty)
                              Container(
                                padding: const EdgeInsets.all(20),
                                child: const Text(
                                  "No excess items",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              )
                            else
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: executive.excessItemsForReport.length,
                                itemBuilder: (context, index) {
                                  final item = executive.excessItemsForReport[index];
                                  final amount = (item['price'] ?? 0.0) * (item['count'] ?? 0);
                                  final isLastItem = index == executive.excessItemsForReport.length - 1;

                                  return Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      border: !isLastItem
                                          ? Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1))
                                          : null,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            item['name'] ?? "",
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            "${item['count'] ?? 0}",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            "${amount.toString()}",
                                            textAlign: TextAlign.end,
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            if (executive.excessRemarks.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border(
                                    top: BorderSide(color: Colors.grey[300]!, width: 1),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Reason",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...executive.excessRemarks.map((remark) => Padding(
                                      padding: const EdgeInsets.only(bottom: 6),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "• ",
                                            style: TextStyle(
                                              color: Colors.black54,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              remark,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )).toList(),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Consumer<SalesExecutiveProvider>(
                    builder: (context12,salesExPro,child) {
                      final status = salesExPro.driverCurrentStatus;

                      if (status == null||salesExPro.currentStatusLoader) {
                        return const Padding(
                          padding: EdgeInsets.only(top:55),
                          child: Center(
                            child: SizedBox(
                                width: 30,
                                height: 30,
                                child: CircularProgressIndicator(color: blue2C3F,)),
                          ),
                        ); // or a placeholder widget
                      }
                      return Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          const SizedBox(
                            height: 13,
                          ),

                          Container(
                            height: 108,
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 14, horizontal: 26),
                            // margin: const EdgeInsets.symmetric(
                            //   horizontal: 16,
                            // ),
                            decoration: BoxDecoration(
                                color: blue4E9E,
                                borderRadius: BorderRadius.circular(17),
                                image: const DecorationImage(
                                  image:
                                  AssetImage('assets/bottleStatusBG_Img.png'),
                                  fit: BoxFit.cover,
                                )),
                            child: Column(
                              children: [
                                FittedBox(
                                  child: Text_Widget(
                                    text: '5 Gallon Bottles ',
                                    color: whiteFFFF,
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                ),
                                sizedBoxHT10,
                                SizedBox(
                                  height: 50,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            const SizedBox(
                                                height: 50,
                                                child: Image(
                                                    image: AssetImage(
                                                        'assets/bottleFilled_Img.png'))),
                                            sizedBoxWT10,
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                children: [
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: '${salesExPro.driverCurrentStatus!.filledFiveGallonStock}',
                                                      fontSize: font14,
                                                      fontweight: wt600,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: "Filled",
                                                      fontSize: font12,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            const SizedBox(
                                                height: 50,
                                                child: Image(
                                                    image: AssetImage(
                                                        'assets/bottleEmpty_Img.png'))),
                                            sizedBoxWT10,
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                children: [
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: '${salesExPro.driverCurrentStatus!.emptyFiveGallonStock}',
                                                      fontSize: font14,
                                                      fontweight: wt600,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: 'Empty',
                                                      fontSize: font12,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            const SizedBox(
                                                height: 50,
                                                child: Image(
                                                    image: AssetImage(
                                                        'assets/bottleDamage_Img.png'))),
                                            sizedBoxWT10,
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                children: [
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text:
                                                      '${salesExPro.finalDamagedCount}',
                                                      fontSize: font14,
                                                      fontweight: wt600,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: 'Damaged',
                                                      fontSize: font12,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),

                          Text_Widget(
                            text: 'Pet Bottles',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: salesExPro.driverCurrentStatus!.petBottles.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final petBottle = salesExPro.driverCurrentStatus!.petBottles[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 40,
                                      width: 40,
                                      margin: EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.all(3),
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
                                        child:Image.network(petBottle.productImage)
                                    ),
                                    Text_Widget(
                                      text: petBottle.name,
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: '${petBottle.stock}',
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          Text_Widget(
                            text: 'Accessories',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          const SizedBox(
                            height: 13,
                          ),
                          ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: salesExPro.driverCurrentStatus!.accessories.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final accessory = salesExPro.driverCurrentStatus!.accessories[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height:40,
                                      width: 40,
                                      margin: EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.all(6),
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
                                        child:Image.network(accessory.productImage)
                                    ),
                                    Text_Widget(
                                      text: accessory.name,
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: '${accessory.stock}',
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text_Widget(
                            text: 'Others',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          const SizedBox(
                            height: 13,
                          ),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: salesExPro.driverCurrentStatus!.others.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final otherItem = salesExPro.driverCurrentStatus!.others[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 40,
                                      width: 40,
                                      margin: EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.all(6),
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
                                        child:Image.network(otherItem.productImage)
                                    ),
                                    Text_Widget(
                                      text: otherItem.name,
                                      fontSize: font14,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '${otherItem.stock}',
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          sizedBoxHT25,


                        ],
                      );
                    }
                ),
                sizedBoxHT15,
                InkWell(
                    onTap: () {
                      callNext(const markExess(), context);
                    },
                    child: const ButtonContainer(
                        ButtonName: 'Mark Shortage or Excess')),
                const SizedBox(
                  height: 13,
                ),
                InkWell(
                  onTap: () async {
                    if (value.hasTodayDamageData) {
                      final damageData = await Provider.of<SalesExecutiveProvider>(context, listen: false).fetchTodayDamage();
                      if (damageData != null) {
                        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
                        provider.loadingFiveGallonBottleController.text = damageData.filledCount.toString();
                        provider.loadedEmptyFiveGallonBottleController.text = damageData.emptyCount.toString();
                      }
                    } else {
                      final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
                      provider.loadingFiveGallonBottleController.clear();
                      provider.loadedEmptyFiveGallonBottleController.clear();
                    }

                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return Dialog(
                          insetPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 24),
                          child: Container(
                            height: 300,
                            decoration: BoxDecoration(
                              color: whiteF7F7,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: const MarckDamage(),
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: ButtonContainer(
                    ButtonName:value.damageButtonText,
                  ),
                ),





                // Image.asset("assets/gif/truck.gif"),
                // // TruckAnimationWidget(),
                // SizedBox(
                //   height: 10,
                // ),
                // Text_Widget(
                //   text: 'Pet Bottles',
                //   fontSize: font14,
                //   fontweight: wt600,
                // ),
                // ListView.builder(
                //   physics: const NeverScrollableScrollPhysics(),
                //   itemCount: petBottlesList.length,
                //   shrinkWrap: true,
                //   itemBuilder: (BuildContext context, int index) {
                //     final petBottle = petBottlesList[index];
                //     return Container(
                //       padding: const EdgeInsets.symmetric(
                //           vertical: 10, horizontal: 10),
                //       margin: const EdgeInsets.symmetric(
                //           horizontal: 3, vertical: 8),
                //       width: width / 1.1,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(15),
                //         color: whiteFFFF,
                //       ),
                //       child: Row(
                //         children: [
                //           Container(
                //             height: 50,
                //             width: 50,
                //             margin: EdgeInsets.only(right: 10),
                //             padding: EdgeInsets.all(3),
                //             decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(10),
                //               boxShadow: const [
                //                 BoxShadow(
                //                   color: grey0D0D,
                //                   blurRadius: 1,
                //                   spreadRadius: 1,
                //                 ),
                //               ],
                //               color: whiteFFFF,
                //             ),
                //             child: Image.asset(PetBottlesImages[index],
                //                 scale: scales[index]),
                //           ),
                //           Text_Widget(
                //             text: petBottle.key,
                //             fontSize: font14,
                //           ),
                //           const Spacer(),
                //           Text_Widget(
                //             text: '${petBottle.value.abs()}',
                //             fontSize: font16,
                //             fontweight: wt600,
                //           ),
                //         ],
                //       ),
                //     );
                //   },
                // ),
                // Text_Widget(
                //   text: 'Accessories',
                //   fontSize: font14,
                //   fontweight: wt600,
                // ),
                // SizedBox(
                //   height: 13,
                // ),
                // ListView.builder(
                //   physics: NeverScrollableScrollPhysics(),
                //   itemCount: accessoriesList.length,
                //   shrinkWrap: true,
                //   itemBuilder: (BuildContext context, int index) {
                //     final accessory = accessoriesList[index];
                //     return Container(
                //       padding: const EdgeInsets.symmetric(
                //           vertical: 10, horizontal: 10),
                //       margin: EdgeInsets.symmetric(
                //           horizontal: 3, vertical: 8),
                //       width: width / 1.1,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(15),
                //         color: whiteFFFF,
                //       ),
                //       child: Row(
                //         children: [
                //           Container(
                //             height: height / 19,
                //             width: 50,
                //             margin: EdgeInsets.only(right: 10),
                //             padding: EdgeInsets.all(6),
                //             decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(10),
                //               boxShadow: const [
                //                 BoxShadow(
                //                   color: grey0D0D,
                //                   blurRadius: 1,
                //                   spreadRadius: 1,
                //                 ),
                //               ],
                //               color: whiteFFFF,
                //             ),
                //             child: Image(
                //               image:
                //               AssetImage(PetBottlesImages[index]),
                //             ),
                //           ),
                //           Text_Widget(
                //             text: accessory.key,
                //             fontSize: font14,
                //           ),
                //           const Spacer(),
                //           Text_Widget(
                //             text: '${accessory.value.abs()}',
                //             fontSize: font16,
                //             fontweight: wt600,
                //           ),
                //         ],
                //       ),
                //     );
                //   },
                // ),
                sizedBoxHT15,
                Consumer<SalesExecutiveProvider>(
                    builder: (context34,salesExPro,child) {
                    return InkWell(
                      onTap: () {
                        DateTime day=DateTime.now();
                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                        salesExPro.setStockTransferDatesDefault();
                        salesExPro.selectedFilter="All";
                        // salesExPro.fetchStockTransferReport(regionId,userId,firstDate,endDate);
                     // callNext(InventoryScreen(regionId: regionId, userId:userId,), context);
                        salesExPro.fetchStockTransferReport(
                          regionId,
                          userId,
                          firstDate,endDate,
                          salesExPro.selectedProduct,);

                     callNext(InventoryScreenNew(regionId: regionId, userId: userId,), context);
                      },
                      child: Container(
                        height: 49,
                        padding: const EdgeInsets.only(left: 15,right: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: blue8ED0,
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/icons/inventory_Icon.png',
                              scale: 2.5,
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              // text: 'Inventory',
                              text: 'Transfer Report',
                              fontSize: font14,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                            const Spacer(),
                            const Icon(Icons.navigate_next_outlined,
                                color: whiteFFFF, size: 22),
                          ],
                        ),
                      ),
                    );
                  }
                ),
                sizedBoxHT15,
                Consumer<SalesExecutiveProvider>(
                    builder: (context23,saleExPro,child) {
                    return saleExPro.underSalesExecutivesList.isNotEmpty?
                      InkWell(
                      onTap: () {
                        saleExPro.clearDistributionControllers();
                    callNext(const ProductDistributionScreen(), context);
                      },
                      child: Container(
                        padding: const EdgeInsets.only(left: 15),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: blueF3FF,
                            border: Border.all(
                              color: blue3F9D,
                            )),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/icons/production_distribution.png',
                              scale: 4.5,
                              color: blue3F9D,
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: 'Product Distribution',
                              fontSize: font14,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                // callNext(ProductDistributionScreen(), context);
                              },
                              icon: const Icon(Icons.navigate_next_outlined,
                                  color: blue3F9D, size: 17),
                            ),
                          ],
                        ),
                      ),
                    ):const SizedBox();
                  }
                ),
                sizedBoxHT15,
                Consumer<SalesExecutiveProvider>(
                    builder: (context23,saleExPro,child) {
                    return saleExPro.underSalesExecutivesList.isNotEmpty?
                      InkWell(
                      onTap: () {
                        DateTime day=DateTime.now();
                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                        saleExPro.selectedExecutive?.staffName="Select Executive";
                        saleExPro.fetchProductDistributionReport(userId,firstDate,endDate);
                        saleExPro.setDistributionDatesDefault();
                      callNext(ProductionDistributionReport(userId: userId, regionId: regionId,), context);
                      },
                      child: Container(
                        padding: const EdgeInsets.only(left: 15),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: blueF3FF,
                            border: Border.all(
                              color: blue3F9D,
                            )),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/icons/production_distribution_report.png',
                              scale: 4.5,
                              color: blue3F9D,
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: 'Product Distribution Report',
                              fontSize: font14,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                // callNext(ProductionDistributionReport(), context);
                              },
                              icon: const Icon(Icons.navigate_next_outlined,
                                  color: blue3F9D, size: 17),
                            ),
                          ],
                        ),
                      ),
                    ):SizedBox();
                  }
                ),



              ],
            ),
          ),
        );
      })
      );
    });
  }
}
