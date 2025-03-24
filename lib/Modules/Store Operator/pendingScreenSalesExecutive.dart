import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/dailyFinalClosingScreen.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/shortageListSection.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/specialOrderSection.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/AccessoriesWidget.dart';
import '../../../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../../../Widgets/petBottlesWidget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../Admin(web)/models/adminModels.dart';
import 'Route_ForStoreOperator.dart';
import 'dailyFinalClosingForSalesExecutive.dart';
import 'modals/class.dart';

class pendingScreenSaleseExecutive extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   pendingScreenSaleseExecutive({
    required this.addedByPhone,
    required this.addedById,
    required this.addedByName,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    final executiveName = ModalRoute.of(context)?.settings.arguments as String? ?? "";

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
      if (!provider.dataInitialized) {
        provider.getStockTransferForExecutive(executiveName);
        provider.setDataInitialized(true);
      }
    });
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final List<Map<String, dynamic>> accessoriesData = [
      {
        "image": 'assets/hot&Cool Dispenser.png',

      },
      {"image": 'assets/bottleRak.png',  },
      {
        "image": 'assets/icons/miniwaterdispenser.png',

      },
      {"image": 'assets/manual pump.png', },
      {
        "image": 'assets/Tissue.png',

      },
    ];



          return Scaffold(
            backgroundColor: whiteF7F7,
            appBar: Appbar_Widget(
                title: executiveName,
                onBackPressed: () {
                  Navigator.pop(context);
                },
                height: height / 12.7),
            body: Consumer<DbProviderForStoreOperator>(
                builder: (context2,value,child) {

                  List<Map<String, dynamic>> petBottlesLoaded = value.petBottlesLoadingList;
                  List<Map<String, dynamic>> accessoriesLoaded = value.accessoriesLoadingList;
                  List<Map<String, dynamic>> petBottlesUnloaded = value.petBottlesUnloadingList;
                  List<Map<String, dynamic>> accessoriesUnloaded = value.accessoriesUnloadingList;

                  // Loaded gallon bottles data
                  int loadedFiveGallon = value.stockTransferData?.fiveGallonBottle ?? 0;
                  int loadedEmptyFiveGallon = value.stockTransferData?.emptyFiveGallonBottle ?? 0;

                  // Unloaded gallon bottles data
                  int unloadedFiveGallon = value.stockTransferData?.unloadedFiveGallonBottle ?? 0;
                  int unloadedEmptyFiveGallon = value.stockTransferData?.unloadedEmptyFiveGallonBottle ?? 0;

                  // Calculate balances
                  int balanceFiveGallon = loadedFiveGallon - unloadedFiveGallon;
                  int balanceEmptyFiveGallon = loadedEmptyFiveGallon - unloadedEmptyFiveGallon;


                  bool showLoaded = value.showLoaded;
                  bool showUnloaded = value.showUnloaded;
                  bool showBalance = value.showBalance;



                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: whiteFFFF,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/driverNew.png",
                                      scale: 4,
                                    ),
                                    Text_Widget(
                                      text: 'Driver Name',
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  children: [
                                    Icon(Icons.phone_outlined, size: 15),
                                    Text_Widget(
                                      text: '+971 2-8765432',
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                Divider(),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/storeOperators.png",
                                      scale: 4,
                                    ),
                                    Text_Widget(
                                      text: 'Sales Name',
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  children: [
                                    Icon(Icons.phone_outlined, size: 15),
                                    Text_Widget(
                                      text: '+971 2-8765432',
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                Divider(),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/storeOperators.png",
                                      scale: 4,
                                    ),
                                    Text_Widget(
                                      text: 'SalesMan Name',
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  children: [
                                    Icon(Icons.phone_outlined, size: 15),
                                    Text_Widget(
                                      text: '+971 2-8765432',
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                Divider(),
                                //sizedBoxHT5,
                              ],
                            ),
                          ),
                          sizedBoxHT10,

                          // SpecialOrderRequestForStoreOperator(),


                          // loaded only section...........
                        if (showLoaded) ...[
                          Bottlestatus_Widget(
                              showDamagedSection: true,
                              title: '5 Gallon Bottles',
                              filledCount: '$loadedFiveGallon',
                              emptyCount: '$loadedEmptyFiveGallon',
                              damagedCount: '0'
                          ),

                          sizedBoxHT15,
                          Text_Widget(
                            text: 'Pet Bottles',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          petBottlesLoaded.isNotEmpty
                              ? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: petBottlesLoaded.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final item = petBottlesLoaded[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 50,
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
                                      child: Image.asset("assets/petBottles/petBottle.png", scale: 3),
                                    ),
                                    Text_Widget(
                                      text: item["productName"] ?? "",
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: "${item['quantity'] ?? 0}",
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                              : Container(
                              padding: EdgeInsets.all(10),
                              child: Text("No pet bottles loaded", style: TextStyle(color: Colors.grey))
                          ),
                          Text_Widget(
                            text: 'Accessories',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          sizedBoxHT5,
                          Container(
                              child:accessoriesLoaded.isNotEmpty
                                  ? ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: accessoriesLoaded.length,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  final item = accessoriesLoaded[index];
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 10),
                                    margin: EdgeInsets.symmetric(
                                        horizontal: 3, vertical: 8),
                                    width: width / 1.1,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: whiteFFFF,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 50,
                                          width: 50,
                                          margin: EdgeInsets.only(right: 10),
                                          padding: EdgeInsets.all(3),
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
                                              "assets/petBottles/petBottle.png",
                                              scale: 3),
                                        ),
                                        Text_Widget(
                                          text: item["productName"] ?? "",
                                          fontSize: font14,
                                        ),
                                        const Spacer(),
                                        Text_Widget(
                                          text: "${item['quantity'] ?? 0}",
                                          fontSize: font16,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              )
                                  : Text("no stock")),],


                          // unloaded only..............
                  if (showUnloaded) ...[
                          Bottlestatus_Widget(
                              showDamagedSection: true,
                              title: '5 Gallon Bottles',
                              filledCount: '$unloadedFiveGallon',
                              emptyCount: '$unloadedEmptyFiveGallon',
                              damagedCount: '0'
                          ),

                          sizedBoxHT15,
                          Text_Widget(
                            text: 'Pet Bottles',
                            fontSize: font14,
                            fontweight: wt600,
                          ),

                          // Pet Bottles - Unloaded
                          petBottlesUnloaded.isNotEmpty
                              ? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: petBottlesUnloaded.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final item = petBottlesUnloaded[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 50,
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
                                      child: Image.asset("assets/petBottles/petBottle.png", scale: 3),
                                    ),
                                    Text_Widget(
                                      text: item["productName"] ?? "",
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: "${item['quantity'] ?? 0}",
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                              : Container(
                              padding: EdgeInsets.all(10),
                              child: Text("No pet bottles unloaded", style: TextStyle(color: Colors.grey))
                          ),

                          sizedBoxHT15,
                          Text_Widget(
                            text: 'Accessories',
                            fontSize: font14,
                            fontweight: wt600,
                          ),

                          // Accessories - Unloaded
                          accessoriesUnloaded.isNotEmpty
                              ? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: accessoriesUnloaded.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final item = accessoriesUnloaded[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 50,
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
                                      child: Image.asset("assets/accessories/${item['productName']}.png",
                                          scale: 3,
                                          errorBuilder: (context, error, stackTrace) =>
                                              Image.asset("assets/petBottles/petBottle.png", scale: 3)),
                                    ),
                                    Text_Widget(
                                      text: item["productName"] ?? "",
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: "${item['quantity'] ?? 0}",
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                              : Container(
                              padding: EdgeInsets.all(10),
                              child: Text("No accessories unloaded", style: TextStyle(color: Colors.grey))
                          ),],


                          // loaded and unloaded means balance.....
                         if (showBalance) ...[
                          Bottlestatus_Widget(
                              showDamagedSection: true,
                              title: '5 Gallon Bottles',
                              filledCount: '$balanceFiveGallon',
                              emptyCount: '$balanceEmptyFiveGallon',
                              damagedCount: '0'
                          ),
                          sizedBoxHT15,
                          Text_Widget(
                            text: 'Pet Bottles ',
                            fontSize: font14,
                            fontweight: wt600,
                          ),


                          value.petBottlesBalanceListUI.isNotEmpty
                              ? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: value.petBottlesBalanceListUI.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final item = value.petBottlesBalanceListUI[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 50,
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
                                      child: Image.asset("assets/petBottles/petBottle.png", scale: 3),
                                    ),
                                    Text_Widget(
                                      text: item.productName ?? "",
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: "${item.quantity ?? 0}",
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                              : Container(
                              padding: EdgeInsets.all(10),
                              child: Text("No pet bottles balance", style: TextStyle(color: Colors.grey))
                          ),

                          sizedBoxHT15,
                          Text_Widget(
                            text: 'Accessories Balance',
                            fontSize: font14,
                            fontweight: wt600,
                          ),

                     //  Accessories - Balance........
                          value.accessoriesBalanceListUI.isNotEmpty
                              ? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: value.accessoriesBalanceListUI.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final item = value.accessoriesBalanceListUI[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 50,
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
                                      child: Image.asset("assets/accessories/${item.productName}.png",
                                          scale: 3,
                                          errorBuilder: (context, error, stackTrace) =>
                                              Image.asset("assets/petBottles/petBottle.png", scale: 3)),
                                    ),
                                    Text_Widget(
                                      text: item.productName ?? "",
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: "${item.quantity ?? 0}",
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                              : Container(
                              padding: EdgeInsets.all(10),
                              child: Text("No accessories balance", style: TextStyle(color: Colors.grey))
                          ),],

                          // Shortagelistsection(),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: SecondaryButton_Widget(
                                text: 'Stock Transfer',
                                width: width / 1.1,
                                height: height / 16,
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DetailsPageStockTransfer(
                                        addedByName: '',addedById: '',addedByPhone: "",executivename: executiveName,
                                        ),
                                      )
                                  );
                                }),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child:PrimaryButton_Widget(
                                text: 'Daily Final Closing',
                                width: width / 1.1,
                                height: height / 16,
                                onPressed: () async {
                                  final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);


                                  await provider.getStockTransferForExecutive(executiveName!);


                                  List<Map<String, dynamic>> fiveGallonLoadingList = [];
                                  if (provider.originalLoadedData['fiveGallon'] > 0) {
                                    fiveGallonLoadingList.add({
                                      "productName": "Five Gallon Bottle",
                                      "quantity": provider.originalLoadedData['fiveGallon'],
                                    });
                                  }

                                  if (provider.originalLoadedData['emptyFiveGallon'] > 0) {
                                    fiveGallonLoadingList.add({
                                      "productName": "Empty Five Gallon",
                                      "quantity": provider.originalLoadedData['emptyFiveGallon'],
                                    });
                                  }


                                  List<Map<String, dynamic>> fiveGallonUnloadingList = [];
                                  if (provider.originalUnloadedData['fiveGallon'] > 0) {
                                    fiveGallonUnloadingList.add({
                                      "productName": "Five Gallon Bottle",
                                      "quantity": provider.originalUnloadedData['fiveGallon'],
                                    });
                                  }

                                  if (provider.originalUnloadedData['emptyFiveGallon'] > 0) {
                                    fiveGallonUnloadingList.add({
                                      "productName": "Empty Five Gallon",
                                      "quantity": provider.originalUnloadedData['emptyFiveGallon'],
                                    });
                                  }


                                  List<Map<String, dynamic>> petBottlesLoadingList = provider.originalLoadedData['petBottles'];
                                  List<Map<String, dynamic>> accessoriesLoadingList = provider.originalLoadedData['accessories'];
                                  List<Map<String, dynamic>> petBottlesUnloadingList = provider.originalUnloadedData['petBottles'];
                                  List<Map<String, dynamic>> accessoriesUnloadingList = provider.originalUnloadedData['accessories'];


                                  provider.updateLists(
                                      fiveGallonLoadingList: fiveGallonLoadingList,
                                      fiveGallonUnloadingList: fiveGallonUnloadingList,
                                      petBottlesLoadingList: petBottlesLoadingList,
                                      petBottlesUnloadingList: petBottlesUnloadingList,
                                      accessoriesLoadingList: accessoriesLoadingList,
                                      accessoriesUnloadingList: accessoriesUnloadingList
                                  );


                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DailyfinalclosingscreenForSalesExecutive(
                                          addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
                                        salesExecutiveName: executiveName,
                                      ),
                                    )
                                  );
                                }
                            ),
                          ),
                          sizedBoxHT20,
                        ],
                      ),
                    ),
                  );
                }
            ),
          );
  }
}
